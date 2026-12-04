
culprit="Alex"

case "$culprit" in

    Alex)
        innocent1="David"
        innocent2="Sarah"
        ;;

    David)
        innocent1="Alex"
        innocent2="Sarah"
        ;;

    Sarah)
        innocent1="Alex"
        innocent2="David"
        ;;

    *)
        echo "Invalid culprit name."
        echo "Choose Alex, David or Sarah."
        exit 1
        ;;

esac

case_dir=$(mktemp -d) || exit 1

trap 'rm -rf -- "$case_dir"' EXIT

cd "$case_dir" || exit 1

mkdir crime_scene
cd crime_scene || exit 1


cat > suspects.txt <<'EOF'
Alex  - Student
David - Lab assistant
Sarah - University employee
EOF

cat > witness.txt <<'EOF'
I saw someone entering the computer lab at 11:30 PM.
The person was carrying a USB drive.
EOF


cat > security_log.txt <<EOF
21:10 - $innocent1 - Library entry
22:45 - $innocent2 - Office exit
23:30 - $culprit - Computer lab entry
23:40 - $culprit - Computer lab exit
EOF


cat > .hidden_clue.txt <<EOF
A USB drive labelled USB-17 was found beside the lab computer.
The inventory record identifies $culprit as its owner.
EOF


cat > confidential.txt <<'EOF'
Recovered file: final_exam.pdf
Destination: USB-17
Copy time: 23:35
EOF


chmod 000 confidential.txt


witness=0
security=0
hidden=0
confidential=0
attempts=0


echo ""
echo "========================================"
echo "       WELCOME TO TERMINAL COURTROOM"
echo "========================================"
echo ""
echo "A confidential exam paper has disappeared."
echo "There are three possible suspects."
echo "Collect four pieces of evidence."
echo "Investigate and identify the culprit."
echo ""

read -r -p "Press Enter to start investigation..." start || exit 0

while true; do

    collected=$((witness + security + hidden + confidential))

    echo ""
    echo "========================================"
    echo "          TERMINAL COURTROOM"
    echo "       Case 001: The Stolen Exam"
    echo "========================================"
    echo "Evidence collected: $collected/4"
    echo "========================================"
    echo "1. Examine crime scene"
    echo "2. View suspect list"
    echo "3. Read witness statement"
    echo "4. Search security records"
    echo "5. Discover hidden evidence"
    echo "6. Unlock confidential evidence"
    echo "7. Inspect file information"
    echo "8. Submit final verdict"
    echo "9. Exit"
    echo "========================================"

    read -r -p "Enter your choice: " choice || break

    echo ""
    echo "----------------------------------------"

    case "$choice" in

        1)
            echo "         CRIME SCENE FILES"
            echo "----------------------------------------"
            echo "UNIX Command: ls -l"
            echo ""

            ls -l

            echo ""
            echo "Crime scene examined successfully."
            ;;

        2)
            echo "            SUSPECT LIST"
            echo "----------------------------------------"
            echo "UNIX Command: cat suspects.txt"
            echo ""

            cat suspects.txt
            ;;

        3)
            echo "          WITNESS STATEMENT"
            echo "----------------------------------------"
            echo "UNIX Command: cat witness.txt"
            echo ""

            cat witness.txt

            if [[ "$witness" == "0" ]]; then

                witness=1
                echo ""
                echo "SUCCESS: New evidence collected!"

            else

                echo ""
                echo "You have already collected this evidence."

            fi
            ;;

        4)
            echo "          SECURITY RECORDS"
            echo "----------------------------------------"
            echo "Hint: Convert 11:30 PM to 24-hour time."
            echo ""

            read -r -p "Enter time (HH:MM): " search_time || break

            echo ""
            echo "UNIX Command: grep"
            echo ""

            if [[ -z "$search_time" ]]; then

                echo "Please enter a valid time."

            elif grep -F -- "$search_time" security_log.txt; then

                if [[ "$search_time" == "23:30" ]]; then

                    if [[ "$security" == "0" ]]; then

                        security=1
                        echo ""
                        echo "SUCCESS: Important evidence collected!"

                    else

                        echo ""
                        echo "You have already collected this evidence."

                    fi

                else

                    echo ""
                    echo "This record is not relevant."
                    echo "Review the witness statement."

                fi

            else

                echo "No matching security records found."

            fi
            ;;

        5)
            echo "            HIDDEN EVIDENCE"
            echo "----------------------------------------"
            echo "UNIX Command: ls -la"
            echo ""

            ls -la

            echo ""
            echo "Hint: Hidden filenames begin with a dot."
            echo ""

            read -r -p "Enter the hidden clue filename: " filename || break

            if [[ "$filename" == ".hidden_clue.txt" ]]; then

                echo ""
                echo "UNIX Command: cat .hidden_clue.txt"
                echo ""

                cat .hidden_clue.txt

                if [[ "$hidden" == "0" ]]; then

                    hidden=1
                    echo ""
                    echo "SUCCESS: Hidden evidence discovered!"

                else

                    echo ""
                    echo "You have already collected this evidence."

                fi

            else

                echo ""
                echo "Incorrect filename. Try again."

            fi
            ;;

        6)
            echo "         CONFIDENTIAL EVIDENCE"
            echo "----------------------------------------"
            echo "Current file permissions:"
            echo ""

            ls -l confidential.txt

            echo ""
            echo "Hint: Give the owner read-only permission."
            echo ""
            echo "Read    = 4"
            echo "Write   = 2"
            echo "Execute = 1"
            echo ""

            read -r -p "Enter permission mode: " mode || break

            if [[ "$mode" == "400" || "$mode" == "0400" ]]; then

                echo ""
                echo "UNIX Command: chmod 400 confidential.txt"

                if chmod 400 confidential.txt; then

                    echo ""
                    echo "Updated file permissions:"

                    ls -l confidential.txt

                    echo ""
                    echo "UNIX Command: cat confidential.txt"
                    echo ""

                    if cat confidential.txt; then

                        if [[ "$confidential" == "0" ]]; then

                            confidential=1
                            echo ""
                            echo "SUCCESS: Confidential evidence unlocked!"

                        else

                            echo ""
                            echo "You have already collected this evidence."

                        fi

                    else

                        echo "Unable to read confidential evidence."

                    fi

                else

                    echo "Unable to change file permissions."

                fi

            else

                echo ""
                echo "Incorrect permission mode."
                echo "The owner requires read-only access."

            fi
            ;;

        7)
            echo "          FILE INFORMATION"
            echo "----------------------------------------"
            echo "UNIX Command: stat security_log.txt"
            echo ""

            stat security_log.txt

            echo ""
            echo "This command displays file metadata,"
            echo "including size, permissions and timestamps."
            echo ""
            echo "These timestamps belong to the game file,"
            echo "not the fictional crime."
            ;;

        8)
            echo "            FINAL VERDICT"
            echo "----------------------------------------"

            if (( collected < 4 )); then

                echo ""
                echo "Insufficient evidence!"
                echo "Evidence collected: $collected/4"
                echo "Collect all four pieces of evidence first."

            else

                echo ""
                echo "Available suspects:"
                echo "Alex"
                echo "David"
                echo "Sarah"
                echo ""

                read -r -p "Who stole the exam paper? " suspect || break

               

                if [[ "${suspect,,}" == "${culprit,,}" ]]; then

                    score=$((100 - attempts * 10))

                    if (( score < 0 )); then
                        score=0
                    fi

                    echo ""
                    echo "========================================"
                    echo "              CASE SOLVED!"
                    echo "========================================"
                    echo "Culprit: $culprit"
                    echo ""
                    echo "INVESTIGATION SUMMARY:"
                    echo ""
                    echo "1. $culprit entered the lab at 23:30."
                    echo "2. The suspect was carrying a USB drive."
                    echo "3. USB-17 belonged to $culprit."
                    echo "4. The exam was copied at 23:35."
                    echo ""
                    echo "Evidence collected: $collected/4"
                    echo "Incorrect verdicts: $attempts"
                    echo "Final score: $score/100"
                    echo "========================================"
                    echo "Congratulations, Detective!"
                    echo "Investigation completed successfully."
                    echo "========================================"

                    break

                elif [[ "${suspect,,}" == "alex" || "${suspect,,}" == "david" || "${suspect,,}" == "sarah" ]]; then

                    attempts=$((attempts + 1))

                    echo ""
                    echo "INCORRECT VERDICT!"
                    echo "10 points deducted."
                    echo "Review your evidence and try again."

                else

                    echo ""
                    echo "Invalid suspect name."
                    echo "Please enter Alex, David or Sarah."

                fi

            fi
            ;;

        9)
            echo ""
            echo "Investigation closed."
            echo "Thank you for playing Terminal Courtroom."
            break
            ;;

        *)
            echo ""
            echo "Invalid choice!"
            echo "Please enter a number between 1 and 9."
            ;;

    esac

    collected=$((witness + security + hidden + confidential))

    echo ""
    echo "----------------------------------------"
    echo "Evidence collected: $collected/4"
    echo "----------------------------------------"
    echo ""

    read -r -p "Press Enter to return to the main menu..." pause || break

done

echo ""
