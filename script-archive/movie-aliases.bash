alias moviestat='ps -C cosmic-idle -o state,cmd'
alias movieon='pkill -STOP -x cosmic-idle && echo "🎬 Movie Mode: ON (Screen sleep disabled)"'
alias movieoff='pkill -CONT -x cosmic-idle && echo "🔒 Movie Mode: OFF (Screen sleep restored)"'
