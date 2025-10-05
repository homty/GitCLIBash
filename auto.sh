#!/bin/bash
CLI() {
    while true; do
        clear
        CurrentBranch=$(git branch --show-current)

        echo "=================Command Interface================"
        echo "Current branch: $CurrentBranch"
        echo "1. Check status"
        echo "2. Create new branch"
        echo "3. Push current branch"
        echo "4. Pull from Git"
        echo "5. Switch branch"
        echo "6. Merge branch into current branch"
        echo "7. Exit"
        echo "=================================================="
        read -p "Choice (1-7): " opt

        case $opt in
            1)
                clear
                git status
                ;;
            2)
                clear
                read -p "Enter new branch name: " bname
                git checkout -b "$bname"
                echo "Switched to new branch: $bname"
                read -p "Do you want to push this branch to remote? (Y/N): " push
                if [[ "$push" == "Y" || "$push" == "y" ]]; then
                    git push --set-upstream origin "$bname"
                    echo "Branch $bname pushed to remote."
                fi
                ;;
            3)
                clear
                git add .
                read -p "Enter commit message: " com
                git commit -m "$com"
                git push
                echo "Changes pushed to branch: $CurrentBranch"
                ;;
            4)
                clear
                git pull
                echo "Pulled latest changes from remote."
                ;;
            5)
                clear
                echo "Available branches:"
                git branch
                read -p "Enter the branch you want to switch to: " BranchToSwitch
                git checkout "$BranchToSwitch"
                CurrentBranch=$(git branch --show-current)
                echo "Switched to branch: $CurrentBranch"
                ;;
            6)
                clear
                echo "Available branches:"
                git branch
                read -p "Enter the branch you want to merge into the current branch ($CurrentBranch): " SourceBranch
				read -p "Enter commit message for this merge: " com
				git merge "$SourceBranch" -m "$com"
                git push
                echo "Branch $SourceBranch merged into $CurrentBranch and commited as $com"
                ;;
            7)
                clear
                echo "Exiting CLI..."
                break
                ;;
            *)
                echo "Invalid choice! Please select 1-8."
                ;;
        esac

        echo ""
        read -p "Press Enter to continue... " c
    done
}

CLI
