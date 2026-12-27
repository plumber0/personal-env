# Control macOS sleep, including when the lid is closed.
alias sleepoff='sudo pmset -a disablesleep 1'  # stay awake with the lid closed
alias sleepon='sudo pmset -a disablesleep 0'   # restore normal sleep
alias sleepstatus='pmset -g | grep SleepDisabled'  # 1 = sleep off, 0 = sleep on
