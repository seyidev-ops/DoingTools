# Freefield's own launcher checks the GPU, driver, Docker and the NVIDIA
# Container Toolkit, then starts the studio. Press Enter in its window to stop.
case "$(uname -s)" in
  Linux) need docker; bash start.sh ;;
  Darwin) die "Freefield needs an NVIDIA GPU, which Macs don't have. Run it on a Windows or Linux PC with an NVIDIA card." ;;
  *) say "On Windows, run this in PowerShell:"
     say "  irm https://raw.githubusercontent.com/neuregex/freefield/main/start.ps1 | iex" ;;
esac
