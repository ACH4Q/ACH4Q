#!/usr/bin/env bash
# Update public repo About descriptions for ACH4Q.
# Requires: gh auth login (scopes: repo)
# Usage: bash scripts/set-repo-descriptions.sh

set -euo pipefail

if ! command -v gh >/dev/null; then
  echo "Install GitHub CLI: https://cli.github.com/" >&2
  exit 1
fi

gh auth status >/dev/null

set_desc() {
  local repo="$1"
  local desc="$2"
  echo "==> $repo"
  gh api -X PATCH "repos/ACH4Q/$repo" -f description="$desc" >/dev/null
}

# --- Pinned (priority) ---
set_desc WinScanner "Local Windows vulnerability & hardening scanner in C#/.NET — registry/WMI audits, threat matching, JSON reports"
set_desc CPP_Modules "1337/42 C++ modules — OOP, STL, templates, inheritance, and modern C++ exercises"
set_desc WebServ "HTTP/1.1 web server from scratch in C++ — sockets, request parsing, routing, CGI"
set_desc Arachnida "Python OSINT toolkit — recursive web spider + EXIF/metadata analyzer (scorpion)"
set_desc Inception "Docker sysadmin lab — custom LEMP stack with hardened Nginx TLS edge"
set_desc LibroStanza "Full-stack bookstore: React, Spring Boot, PostgreSQL, Vault, ModSecurity WAF, Prometheus/Grafana"

# --- Profile / site ---
set_desc ACH4Q "GitHub profile — cybersecurity student @ 1337/UM6P · labs, tooling, contacts"
set_desc ach4q.github.io "Personal GitHub Pages portfolio"

# --- Cyber / 1337 highlights ---
set_desc ft_otp "TOTP authenticator (RFC 6238) — generate and validate one-time passwords"
set_desc ft_onion "Hidden-service experiment — host a web page over Tor (.onion)"
set_desc ft_linear_regression "Linear regression from scratch in Python (gradient descent, MSE)"
set_desc Quantum-Computing "Quantum computing concepts explored through a cybersecurity lens"
set_desc RSA-Factoring-Challenge "RSA factoring challenge — practice attacking weak moduli"
set_desc auto-docker-installer-script "Bash helper to install and bootstrap Docker quickly"
set_desc Inception-of-things "K3s/K3d and CI/CD lab (Inception-of-Things style)"
set_desc Inception-webGallery "Web gallery companion for the Inception Docker lab"
set_desc 1337 "Collection of 1337 (42 Network) curriculum projects"
set_desc 1337-Cursus "Personal journey through the 1337 coding school cursus"
set_desc tinky-winky "Educational Windows keylogger lab for input-hook research & defensive detection (authorized use only)"

# --- ALX / foundations ---
set_desc alx-low_level_programming "ALX low-level programming track in C"
set_desc alx-higher_level_programming "ALX higher-level programming track in Python"
set_desc alx-system_engineering-devops "ALX system engineering & DevOps — shell, networking, automation"
set_desc alx-zero_day "ALX foundations — first steps as a software engineer"
set_desc zero_day "Early software engineering practice repository"
set_desc printf "Custom printf implementation (ALX)"
set_desc binary_trees "Binary trees algorithms (ALX)"
set_desc AirBnB_clone "AirBnB clone — console and object storage (ALX)"
set_desc AirBnB_clone_v3 "AirBnB clone v3 — RESTful API"
set_desc Fix_My_Code_Challenge "Debugging challenge — fix broken codebases"

echo "Done. Refresh https://github.com/ACH4Q"
