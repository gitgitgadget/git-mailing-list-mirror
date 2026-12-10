Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901183;
	b=WJ8VAvgWdoPCMMIt7qU7MXWUewdNP0ueTJrdqtUM/LvSS3L2lr2RKx2VOCm0kWPY3Bwi
	 y+I4AKB1y755gT/uK1CRJc1Zl1p9y6/USFX/cEFxbMZBc7uo5qOXtQuZRXIH8R9d0/gAq
	 Hw9IV3DVbfhKGwjbU/xz2QzSN6FkiGSeSDiTkXngFkKkDys7kkhAXms63WV5+zXDNkIxI
	 8ax5iHSX6aX3KwNRRXkCvQ1rdVHP4YPzFFyM7NXGhWeCb1AB6R1PBVbItUOMZKBNF5NQL
	 znb8jyNCFFULrLZyxnoy08yWGxCEhKYKz6rRblGnZNPNw3qcrKQYrFhioMMm28kauKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=9GDrICnhj3V52P9cWH4in83ZK+zR96hqGCfRLy9Q56A=;
	b=zBhUPkKfvzN4heEqTD5mfDMpB9XvrzdiEhNmZ4tpX+QxF2AsenyL8bO5zyXODuMkdc05
	 FHuX0E9UKYP4UBetvfEURYqpWNARX0qhnm8+9dV+i8l5eBNEP1uX2Afq086TOEc2YRNup
	 hkRIaHnYDAZkGVvpwUGkMkGb5bayQhpQLZ1O/hwHQ5DbZ1+he3cN+DZseokDHHZz0Qri3
	 ob99DCpdE8bdOiE2VH7OGmEtjHue2o3/vDbgDWo2dpKcIv2m6LjZJvNu72EzoOrLjGyzo
	 0H8sZ5vMMAOyG5HkNTZofIp99JKIR5hcB0JgBke2YfXqhJws785pv0+I8v/9/P13SZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JG0oPFDG;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E62B606A33B
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 11:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E62B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JG0oPFDG
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-949dcf80821so51533185a.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 03:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901181; x=1797505981; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9GDrICnhj3V52P9cWH4in83ZK+zR96hqGCfRLy9Q56A=;
        b=JG0oPFDGaYUuLQcvAlTUNMybwaAnijoLFHMMKmrKhSNsi4oS3jm2BC+Sj05D1cN2CO
         VcC4EH7M/+DIxmZPXbi7vd4lNm2azEs0l/Tkj+eTAp4sc/18umJEui6JOKTc+deiqwiJ
         tg21MFRLWJXzO5cBOsc1h1Ul3b9eq0I05mDRil7HDANz9VbMYlQ6iMTqGTCs2Oir9qmJ
         NrWiPouSDxPpa/AIUeTcNkF00DS7ceNr12dOvdsU79XC1gjnmKf5MS2UuFaWfLvTh6o+
         u2SO38wJuRqtKsKoVSKCNL3IciZgS2Y5R4I24w8yF4P6uCEHOR3D9SRvWSzr+iobyXjc
         4Zcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901181; x=1797505981;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9GDrICnhj3V52P9cWH4in83ZK+zR96hqGCfRLy9Q56A=;
        b=ov8yIzQrgmovSGYS27x+AziEVtN6xnz9+fkQUYD+2EeJkK3ecUneT1s2W3pA9gjBI/
         +XjtGp5IhGDFdV19qAmO2YHnaok6zASapzG4M43s9cBRzlce25obP3Y26LHxTvG6fk56
         RKwMlkcPYXx8Ou0T3fjAw2ziYcQN9p5yJhRaVDVSN/d72CIFjrsswC7HivjzJyuAsWHM
         /iSBVzAX6q8cpu6ktNykovJUsvmjs3gF/uXHxBr17L4s70s4OCEpnqUwLz9gouPrKMlD
         uZ+wREIB/RlECusvyb3OH2Wq9z/t7rALryo/kSbx/M0SHbGlW4/7jb6XgnITndu3HUL2
         k3Ow==
X-Gm-Message-State: AB4q+uGedP1LGYR9Ic7Fh2koT+d22jLMA61zPQRGW7OIvQwPWc5HOpD4
	s50XccE7W5PPTBalnbPKPaCH2AAKvAw9vVuLo8GzN7taG1+noOb/yugr0xztog==
X-Gm-Gg: AZFdTZdYM3Khge1c18npqbSH+Or+N9IeEBCElNyAUBnMsFsaxxZmHQEgc/8DmdBbDRH
	ESZZFAk6HU6+tUax9vpE/QUtdzCuVhGHk/mmQCMgj5OUy+iXaS/zysLFlZjpm0ZiENmA2zoRIcw
	qcGEsHrE0wAOHaxP4N4YwjOt1Vnvgs7tr+cXufMttpC/W5czpNgQPuojH6gDGFLa/NMyqqLB5qQ
	XzMrABOuZQPhE1vBlM7bSgg+Pntox6F0qGzyBIJZKwd/CDQci6sxvJ/RtC+Cn0a/n4wjghuXmgi
	/cUkiQf0WB5TFIcnVMRFtcKzP6iHKOgP7zW84g1tVnJknt+Y0cHutbEym9ITMDRWlS5MVxWbZpJ
	gkQerDuEfFJ+IvgKAq9td8QhAcS6ivWSkJ4LliZNXRiWNv80aT20hHTIQamRsoTEoccer9e54dh
	KO9PQ0aLJpjfeOH7Am0McaIow3XMEU6tjxj+1yt36XJYENzfgiAOCTyeEgn9lMmDPUccBj/zBkn
	qd8S8pUjDDsgAG+UIfZqmOENjVZ428r98cQxUxQ+6iKU/lGYrKnETGx1vHZKQ1+Li3XjIIyeFQU
	OLtZ8iedtYZ/jf0wKqWjAByOEZwJO49DKbs=
X-Received: by 2002:a05:620a:6013:b0:949:49f0:3adb with SMTP id af79cd13be357-94ac2d0bf7emr1009228685a.3.1796901181175;
        Thu, 10 Dec 2026 03:13:01 -0800 (PST)
Received: from [127.0.0.1] ([172.203.100.132])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac451f62asm412001585a.42.2026.12.10.03.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:13:00 -0800 (PST)
Message-Id: <pull.2329.git.1796901180.gitgitgadget@gmail.com>
From: "Matthew John Cheetham via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 11:12:57 +0000
Subject: [PATCH/RFC 0/3] safe.host: limit the hosts Git connects to
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Johannes Schindelin <johannes.schindelin@gmx.de>,
    Matthew John Cheetham <mjcheetham@outlook.com>

I'm sending this as an RFC. The series is complete, with documentation and
tests, but the interface would be hard to change once released, so I'd most
like feedback on the open questions below.

--

Git gives users a fair amount of control over how it talks to remotes
(protocol.allow [1]), but none over where. Once a protocol such as HTTPS or
SSH is allowed, a remote URL can point Git at any host, whether it was typed
by the user, recorded in .gitmodules, rewritten by url.<base>.insteadOf, or
reached by following an HTTP redirect or an http-alternates entry.

A major motivation is that many attacks on Git clients depend on the victim
connecting to a remote the attacker controls, whether to serve a malicious
repository or to exploit a bug in how the client handles the server's
responses. Usually that is within the user's control; they choose what to
clone or fetch, and can inspect a URL before using it. Recursive submodule
clones take that choice away, as Git fetches from whatever URLs the
superproject's .gitmodules lists, and then from those listed by each
submodule in turn, before the user has had any chance to look at them.

For example, CVE-2020-5260 [2] and CVE-2024-52006 [3] let a crafted URL make
Git send stored credentials for one host to another, and both advisories
warn against recursive clones of untrusted repositories. Other attacks
exploit bugs in how the client handles a server's responses, e.g.
CVE-2026-111497 [4], an out-of-bounds write in the Brotli decoder that any
server Git fetches from over HTTP can trigger when libcurl is built with
Brotli support. This is where restricting hosts helps most; an attacker can
host a malicious repository on a trusted forge, but cannot make that forge
send a malicious response.

Organisations that want to be sure their source code only travels to and
from hosting services they trust, e.g. their GitHub or Azure DevOps instance
or a server they host internally, today have only network-level controls
such as proxies and firewalls to rely on, and those are not always in place
on developer machines and build agents.

This series adds a multi-valued safe.host setting, modelled on
safe.directory [5], that lists the hosts Git is allowed to connect to:

[safe]
    host = github.com
    host = gitlab.com
    host = https://*.visualstudio.com
    host = dev.azure.com
    host = http://corp-scm-server:8080


When safe.host is not set, every host is allowed, so nothing changes unless
a user or administrator opts in. As with the other safe.* settings, it is
only read from protected configuration [6] (system, global and command
line), so a repository cannot change the list for itself. An empty value
resets the list, and "*" allows all hosts, just like safe.directory. A
refused connection fails with advice on how to allow it, again like
safe.directory.

To be clear, safe.host does not replace network-level protections in
environments that need them. It only governs the connections Git itself
makes, and it is a default rather than an enforced policy; a user can reset
a list set in the system config from their own global config. safe.host also
does not know who owns the repositories on a trusted host, so trusting
github.com trusts every repository hosted there. It is meant as one more
layer of defence in depth, so that Git cannot be quietly pointed at a server
nobody chose to trust.


Open questions
==============

 1. Is this something Git itself should do, given that network-level
    controls exist? I think the cases above, recursive submodule clones in
    particular, make it worthwhile, but I'd like to hear other views.

 2. Naming: safe.host is singular, like safe.directory, because each entry
    names one host. Would safe.hosts read better, or something else
    entirely, e.g. safe.url, given that entries can include a scheme and
    port (though not a path)?

 3. Is the entry syntax right? In particular, should an entry without a port
    match any port (as now) or only the scheme's default port, and should
    *.example.com match only one level of subdomain (as now, like
    http.<url>.* [7]) or any depth?

 4. Once the list is reset with an empty value and nothing is added back,
    Git refuses to connect to any remote host, as safe.directory does. Is
    that right, or should an empty list mean "not configured"?

 5. Third-party remote helpers and proxies are not checked, and for SSH the
    host comes from the URL rather than from ~/.ssh/config. Are any of these
    gaps a problem in practice?

 6. With libcurl older than 7.80.0, Git cannot check every request that
    follows a redirect, so it stops following redirects while safe.host is
    restricted. Is that the right fallback, or should Git refuse to use HTTP
    at all in that case?


Entry syntax
============

Each entry has the form "[<scheme>://]<host>[:<port>]". The scheme and port
are both optional, and match anything when omitted:

example.com            any scheme, any port
https://example.com    HTTPS only, any port
example.com:2222       any scheme, port 2222 only
ssh://*:22             ssh to any host, port 22 only
127.0.0.1              IPv4 address, any scheme, any port
[::1]                  IPv6 address, any scheme, any port


If the remote URL has no port, the scheme's default port is assumed, so
"example.com:443" matches https://example.com/repo.git. scp-like URLs
("user@host:path") use the ssh scheme. A host component of "*" matches
exactly one DNS label, as in http.<url>.* [7], so "*.example.com" matches
git.example.com but neither example.com nor a.b.example.com. IPv6 literals
must be bracketed. Entries containing a path or a user name are ignored with
a warning rather than being silently misread.

The main design question was whether scheme and port should be supported,
required or forbidden. I went with optional:

 * Requiring a scheme makes the common case ("I trust github.com") more
   verbose, and leaves scp-like SSH URLs, which have no scheme, awkward to
   describe.

 * Forbidding scheme and port leaves no way to say "HTTPS only" or "only
   port 8080 on our internal server", both of which seem likely to be
   wanted.

 * An omitted port could instead mean "the scheme's default port". But the
   trust being expressed is in the host, and I doubt users would expect
   "example.com" to reject ssh://example.com:2222.


Where it is enforced
====================

 * git:// and SSH (including scp-like URLs) are checked in git_connect(),
   using the host and port it has already parsed, just before connecting.

 * http, https, ftp and ftps are checked in http.c. The remote URL is
   checked up front in http_init(). The harder part is that curl can be sent
   to another host after that check, by a redirect or an http-alternates
   entry. Patch 3 handles this with two curl callbacks that inspect the
   effective URL: CURLOPT_SOCKOPTFUNCTION [8] refuses before a new
   connection is made, and CURLOPT_PREREQFUNCTION [9] refuses before a
   request is sent over a reused one (e.g. to a proxy). An http-alternates
   entry on a disallowed host is skipped with a warning, like one using a
   disallowed protocol.

Some things are deliberately out of scope:

 * Local paths and file:// URLs are never restricted.

 * Third-party remote helpers ("foo::<url>", unknown schemes) are not
   checked, as Git cannot know where they connect; protocol.allow already
   covers them.

 * For SSH, the host checked is the one in the URL, not whatever
   ~/.ssh/config maps it to. Proxies (http.proxy, core.gitProxy) are not
   checked either.


Known limitations
=================

 * CURLOPT_PREREQFUNCTION needs libcurl 7.80.0, newer than our minimum of
   7.61.0. When built against, or running with, an older libcurl, Git
   refuses to follow redirects at all while safe.host is restricted, rather
   than following them unchecked. This fails closed, and only affects people
   who have opted in.

 * A disallowed redirect target may still be looked up in DNS before it is
   refused, as curl has no hook that sees every name lookup.


Patches
=======

 * 1/3 urlmatch: expose host glob matching
   
   A small refactor so that safe.host can share the wildcard matching used
   by http.<url>.*.

 * 2/3 transport: add safe.host to restrict remote hosts
   
   The setting and its documentation, and enforcement for git:// and ssh,
   with tests in t5816.

 * 3/3 http: enforce safe.host
   
   Enforcement for HTTP(S) and FTP(S), including redirects and
   http-alternates, with tests in t5817.


References
==========

[1] protocol.allow in git-config(1):
https://git-scm.com/docs/git-config#Documentation/git-config.txt-protocolallow

[2] CVE-2020-5260 advisory:
https://github.com/git/git/security/advisories/GHSA-qm7j-c969-7j4q

[3] CVE-2024-52006 advisory:
https://github.com/git/git/security/advisories/GHSA-r5ph-xg7q-xfrp

[4] CVE-2026-111497:
https://www.cve.org/CVERecord?id=CVE-2026-111497

[5] safe.directory in git-config(1):
https://git-scm.com/docs/git-config#Documentation/git-config.txt-safedirectory

[6] Protected configuration, under SCOPES in git-config(1):
https://git-scm.com/docs/git-config#SCOPES

[7] http.<url>.* URL matching in git-config(1):
https://git-scm.com/docs/git-config#Documentation/git-config.txt-httplturlgt

[8] libcurl's CURLOPT_SOCKOPTFUNCTION:
https://curl.se/libcurl/c/CURLOPT_SOCKOPTFUNCTION.html

[9] libcurl's CURLOPT_PREREQFUNCTION:
https://curl.se/libcurl/c/CURLOPT_PREREQFUNCTION.html

Thanks,
Matthew

Matthew John Cheetham (3):
  urlmatch: expose host glob matching
  transport: add safe.host to restrict remote hosts
  http: enforce safe.host

 Documentation/config/http.adoc |   3 +-
 Documentation/config/safe.adoc |  61 +++++++++
 connect.c                      |  35 +++++
 git-curl-compat.h              |   7 +
 http-walker.c                  |   5 +
 http.c                         | 141 ++++++++++++++++++++
 http.h                         |   6 +
 t/lib-httpd/apache.conf        |   1 +
 t/meson.build                  |   2 +
 t/t5816-safe-host.sh           | 218 +++++++++++++++++++++++++++++++
 t/t5817-safe-host-http.sh      |  98 ++++++++++++++
 transport.c                    | 227 +++++++++++++++++++++++++++++++++
 transport.h                    |  32 +++++
 urlmatch.c                     |  18 ++-
 urlmatch.h                     |  12 ++
 15 files changed, 858 insertions(+), 8 deletions(-)
 create mode 100755 t/t5816-safe-host.sh
 create mode 100755 t/t5817-safe-host-http.sh


base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2329%2Fmjcheetham%2Fsafe-hosts-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2329/mjcheetham/safe-hosts-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2329
-- 
gitgitgadget
