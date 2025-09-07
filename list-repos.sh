gh repo list -L 100 --json name,description,visibility,updatedAt \
  | jq -r '["NAME","DESCRIPTION","INFO","UPDATED"],
            (.[] | [
              .name,
              (.description // "" | gsub("[\r\n\t]+"; " ") | sub("^\\s+";"") | sub("\\s+$";"")),
              .visibility,
              .updatedAt
            ]) | @csv' \
  > repos.csv
