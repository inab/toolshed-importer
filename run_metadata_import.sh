pip install --cache-dir .pip_cache/ -r requirements.txt
echo "⚙️ Running main task"
python3 ./main.py -l DEBUG
echo -e "\n\✨ Execution finished\n\\n\"