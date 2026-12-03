#!/bin/bash

HIGHLIGHT=$'[1;92m'
BASE=$'[33m'
BOLD=$'[1m'
RESET=$'[m'
WARN=$'[1;91m'

function print_net_details {
	if [[ -n $1 ]]; then
		local NAMESPACE_CMD="ip netns exec $1"
		echo -e "	${BASE} Namespace ${BOLD}$1${RESET}:"
	else
		local NAMESPACE_CMD=""
		echo -e "	${BASE} Default Namespace${RESET}:"
	fi

	local EXTERNAL_IP=""

	if [[ -z ${EXTERNAL_IP} ]]; then
		EXTERNAL_IP=$(${NAMESPACE_CMD} dig +short myip.opendns.com @resolver1.opendns.com)
	fi

	if [[ -z ${EXTERNAL_IP} ]]; then
		EXTERNAL_IP=$(${NAMESPACE_CMD} dig +short txt ch whoami.cloudflare @1.0.0.1)
	fi

	if [[ -z ${EXTERNAL_IP} ]]; then
		EXTERNAL_IP=$(${NAMESPACE_CMD} dig TXT +short o-o.myaddr.l.google.com @ns1.google.com)
	fi

	if [[ -z ${EXTERNAL_IP} ]]; then
		EXTERNAL_IP=$(${NAMESPACE_CMD} wget -O - ifconfig.me)
	fi

	EXTERNAL_IP=$(echo ${EXTERNAL_IP} | sed -E 's/"//g')

	echo -e "    💡  ${RESET}${BASE} WAN IP: ${HIGHLIGHT}${EXTERNAL_IP}${RESET}"
	VPN_STATUS=$(
		${NAMESPACE_CMD} whois ${EXTERNAL_IP} | grep -iE '^netname|^orgname|^country' | sed -E -e "s/\b([[:alpha]]{2})\b/${BOLD}\1${BASE}/" -e 's/^/		/'
	)
	echo -e "    🌐  ${RESET}${BASE} Network Info:\n\n$VPN_STATUS${RESET}"
}

#export -f print_net_details

echo -e ""
echo -e "${BOLD}Transfer LXC Container${RESET}"
echo -e "    🖥️  ${RESET}${BASE} OS: ${HIGHLIGHT}$(grep ^NAME /etc/os-release | cut -d= -f2 | tr -d '"') - Version: $(grep ^VERSION_ID /etc/os-release | cut -d= -f2 | tr -d '"')${RESET}"
echo -e "    🏠  ${RESET}${BASE} Hostname: ${HIGHLIGHT}$(hostname --fqdn)${RESET}"
echo -e "    💡  ${RESET}${BASE} LAN IP: ${HIGHLIGHT}$(hostname -I | awk '{print $1}')${RESET}"

print_net_details
print_net_details $(ip netns list)
