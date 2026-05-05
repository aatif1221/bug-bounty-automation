#!/bin/bash



domain=$1

resolvers="/root/resolvers.txt"
wordlist="/root/wordlist/burte_force.txt"

mkdir -p  $domain $domain/urls $domain/js_files $domain/wordlists $domain/gf

bold="\e[1m"
lightblue='\e[38;5;109m'
end='\e[0m'
red="\e[31m"
yellow="\e[0;33m"
left="⡷⠂"
right="⠐⢾"
OKBLUE="\033[94m"
cyan="\u001b[36;1m"
bbm="\u001b[45;1m"
black='\e[38;5;016m'
bluebg='\e[48;5;038m'${black}
red='\e[31m'
lightred='\e[91m'
blink='\e[5m'
lightblue='\e[38;5;109m'
green='\e[32m'
greenbg='\e[48;5;038m'${black}
yellow='\e[33m'
logo='\033[0;36m'
upper="${lightblue}╔$(printf '%.0s═' $(seq "70"))╗${end}"
lower="${lightblue}╚$(printf '%.0s═' $(seq "70"))╝${end}"
#right=$(printf '\xE2\x9C\x94')
cross=$(printf '\u2718')
subdomains=" ⇢ Searching for  Subdomain ⇠ "
masscan="☉ Running Masscan ☉"
redbg='\u001b[41;1m'
urls=' 【✚】 Collecting Urls 【✚】'
word='「Finding wordpress 」'
spider='『Spidering Started』'
takeover='『 Subdomain Takeover 』'
gf='Gf Started'
wordlist=' ▶ Making Wordlist for ◀'
ip='Finding Target ip Adresses'
fuzz='Fuzzing'
js='Finding Js files'

Banner(){

printf "${cyan}${logo}
                         .,,:;;iiiiii;;:,,.                
                   ,;1tLC088@@@@@@@@@@@@@@880GCLti.         
                 i08@@@@@@@@88888888888888@@@@@@@@8f.       
                ;@@88888888888888888888888888888888@0,      
               .0@8@@8888888888888888888888888888@@8@0.     
               i@@8L1;;;itC08@8888888888@8GLti;;itG@8@f     
               L 01;ii;:,..:1G@@888888@8L;,..,:;i;;f8@8.    
               0@008@@880Ct;,.;G@88888f,.:ifG088@@8G88@i    
              ,88@@88@@@@@@8Gt1G@88888L1L08@@@@@@8@@@8@f    
               ;@8@8@8GCCLLCG00G8@8888@0G80GCCCGG0@@8@8@    
              i 008Gt1      .L88888880Li:.     ;1f0@08@C    
              i@0ft1t1       ;;L@088@80@       1i1tL8@C    
              i@088@80GGGGG08@@8G88@8G@@80GCCCCG088800@    
              ;@@@88@@@@@@@@@88GG8888C0@@@@@@@@@@8@@8@f    
              ,@8888888888@@@8GGG@888GG088@@8888888888@i    
               .0@@@@@@@@@8008080G@888G8808008@@@@@@@@8@,    
               C8C008800GGG008800@88@00@800CGG088800C80     
               i@CfC,:0888@888LC08880GLC88@@888G:;GfC@t     
               .8@CLC :8@@@@@@81,,;:,,f@@@@@@@L :0LC@8,     
                t@8LCC..11111;.  ;0G:  ,;i111: 18LL8@f      
                .0@8CLGt;;;;;:,,iGCGC;,,:;;;;iC8fC@@8.      
                 :8@@GL8@@@@@@800GGGGG08@@@@@@0L0@@@i       
                  :0@@8C088888@@8G00G@@@888880C8@@8i        
                   .f8@8008888888i  t@888888008@@C,         
                     ,L@@8888888@t  C@8888888@@G;           
                       :C@@888888,  i 88888@@Gi             
                         ;C@@@88@:  1@88@@8L;               
                           :L8@@@t  C@@@0f,                 
                             ,1C80.:80Li.
"




printf "${cyan}${logo}╭───────────────────────────────────────────────────────────────────────────────╮
  ${cyan}${greenbg} ✞ Believe ✞ ${end}        ${green}BRAIN POWER IS THE MAIN POWER.....${end}🧠

     
     ${logo}${cyan} ➬ Coded By Rohan_Lew ${end}
${cyan}${logo}╰───────────────────────────────────────────────────────────────────────────────╯"



}
Banner


domain_enum(){

printf "\n${upper}\n\t${logo}          ${subdomains}\n${lower}${end}\n\n"

findomain-linux -t $domain
subfinder -d $domain -config /root/config/config.yaml -v -o $domain/subfinder.txt 
assetfinder -subs-only $domain | tee $domain/assetfinder.txt
amass enum -passive -norecursive -noalts -d $domain -config /root/config.ini -o $domain/amass.txt
github-subdomains -d $domain  -t /root/token.txt -k -o $domain/github_subdomain.txt 
puredns bruteforce /root/wordlist/all.txt $domain  --resolvers $resolvers -w $domain/brute_force.txt
cat $domain/*txt | sort -u | tee $domain/temp_subdomains.txt
#altdns -i $domain/temp_subdomains.txt -o $domain/temp_alt.txt -w /root/wordlist/permuted_wordlist.txt -r -s $domain/altdns_domains.txt
cat $domain/*txt | sort -u | tee $domain/final_temp_domains.txt
rm $domain/assetfinder.txt
rm $domain/amass.txt
rm $domain/subfinder.txt
rm $domain/github_subdomain.txt
rm $domain/brute_force.txt
#rm $domain/altdns_domains.txt

}
domain_enum



resolving_domains(){

cat $domain/final_temp_domains.txt | httpx | tee $domain/subdomains.txt 

}
resolving_domains

echo -e "\n${left}${cyan} Subdomain Enumeration Done ${end}${right}\n"

ports_scannig(){

printf "\n${upper}\n\t${red}               ${ip}\n${lower}${end}\n\n"

domaintoip.sh $domain/temp_subdomains.txt $domain/ips.txt

printf "\n╔════════[ ${bold}${bluebg}${masscan}${end} ]═════════╗\n"



cat $domain/ips.txt| naabu -v | tee $domain/open_ports.txt


}
ports_scannig

printf "\n${upper}\n\t${logo}          ${urls}\n${lower}${end}\n\n"

printf "\n${yellow}Fecthing Urls Using Gau${end}....\n"

cat $domain/subdomains.txt | gau | tee $domain/urls/gau.txt

printf "\n${red}Urls Fecthed using gau${end}\n"

printf "\n${yellow}Fecthing Urls Using waybackurls ${end}\n"

cat $domain/subdomains.txt | waybackurls | tee $domain/urls/wayback.txt

printf "\n${red}Urls Fecthed using wayback${end}\n"

printf "\n${left}${yellow} Done ${end}${right}\n"

echo -e "\n${bold}${greenbg} 🕷 Spidering $domain 🕷 ${bold}${end}\n"

python3 ~/tools/ParamSpider/paramspider.py -d $domain -o $domain/urls/param.txt


cat $domain/urls/*.txt | sort -u | uro | tee $domain/urls.txt

rm $domain/urls/wayback.txt
rm $domain/urls/param.txt
rm $domain/urls/gau.txt
rm $domain/urls/ -r

cat $domain/urls.txt | gf xss | tee $domain/gf_xss.txt
cat $domain/urls.txt | gf redirect | tee $domain/gf_redirect.txt
cat $domain/urls.txt | grep -E "\\.xls|\\.xlsx|\\.json|\\.pdf|\\.sql|\\.doc|\\.docx|\\.pptx" | tee $domain/infromation_disclosure.txt
cat $domain/gf_xss.txt | qsreplace '"><Svg OnNs OnLoad=alert`1337`>' | freq | tee $domain/vuln_xss.txt
cat $domain/gf_xss.txt | qsreplace '"><img src=x onerror=alert(1);>' | freq | tee $domain/vuln_xss.txt

nuclei -l $domain/gf_redirect.txt -t /root/nuclei-templates/redirect.yaml | tee $domain/open_redirection.txt
nuclei -l $domain/subdomains.txt -t /root/nuclei-templates/cves | tee $domain/cves.txt
nuclei -l $domain/subdomains.txt -t /root/nuclei-templates/vulnerabilities | tee $domain/vulnerabilities.txt
