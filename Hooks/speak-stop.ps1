Add-Type -AssemblyName System.Speech
$synth = New-Object System.Speech.Synthesis.SpeechSynthesizer

# Optionnel : choisir une voix française si disponible
$voices = $synth.GetInstalledVoices() | Where-Object { $_.VoiceInfo.Culture.Name -like "fr-*" }
if ($voices) {
    $synth.SelectVoice($voices[0].VoiceInfo.Name)
}

$synth.Speak("C'est bon j'ai fini, tu peux vérifier")