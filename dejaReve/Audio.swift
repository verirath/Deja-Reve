import Foundation
import AVFoundation

class AudioRecorderPlayerManager: NSObject, ObservableObject, AVAudioRecorderDelegate, AVAudioPlayerDelegate {
    var audioRecorder: AVAudioRecorder?
    var audioPlayer: AVAudioPlayer?
    @Published var recording = false
    @Published var playback = false
    
    // Path for storing the recorded audio file
    let filename = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("audioRecording.m4a")
    
    override init() {
        super.init()
        setupRecorder()
    }
    
    func setupRecorder() {
        let recordingSettings = [
            AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
            AVSampleRateKey: 12000,
            AVNumberOfChannelsKey: 1,
            AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
        ]
        
        do {
            audioRecorder = try AVAudioRecorder(url: filename, settings: recordingSettings)
            audioRecorder?.delegate = self
            audioRecorder?.prepareToRecord()
        } catch {
            print("Audio recorder setup failed: \(error)")
        }
    }
    
    func startRecording() {
        AVAudioSession.sharedInstance().requestRecordPermission { granted in
            if granted {
                do {
                    try AVAudioSession.sharedInstance().setCategory(.record, mode: .default)
                    try AVAudioSession.sharedInstance().setActive(true)
                    self.audioRecorder?.record()
                    DispatchQueue.main.async {
                        self.recording = true
                    }
                } catch {
                    print("Failed to start recording: \(error)")
                }
            } else {
                // Handle case where user denied recording permission
                print("Recording permission denied")
            }
        }
    }
    
    func stopRecording() {
        audioRecorder?.stop()
        recording = false
        setupPlayer() // Prepare for playback after recording
    }
    
    func setupPlayer() {
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: filename)
            audioPlayer?.delegate = self
        } catch {
            print("Playback setup failed: \(error)")
        }
    }
    
    func startPlayback() {
        audioPlayer?.play()
        playback = true
    }
    
    func stopPlayback() {
        audioPlayer?.stop()
        playback = false
    }
}
