Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901185;
	b=lSKCK5886U1f7nF4h10oWDR7hQ0C2O8C3QRcTUtzptWdY6kGITxh1/LAovx6G195QiZ7
	 ZuVVNB9zZk0lABPUSKOJkE2JYWjHpfkA4C6RkbdxQSfibrY4j/6NOBSeyeB0jPf3X4AsU
	 rbHZdF/KpyKMgPxq76n1t7uvhZD9omYI1bAstwDTAi29r6HkUm4m3tf9g3fJO0YTrDuQh
	 lyWCMcSX16zoIf2hrj71bQRN6d9RMtTc9KUcTDFmgsLMwadJgkMb3xUVX4k3NXEjS17nA
	 TYTJOzNdGvkNWE5/tIcE6daBtR7ZP3DzRfJcMsNcPyufOUSAh8iDSw8y5eDG/jE0L1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=dEsf4do5TSGbL5kezaLaoy1HS8VCVXjcFI76NvmG6tw=;
	b=mHDEPINT1UOgjT71I14SZx57EhN2c3azq3iq0D2pzDL5kPFCw0fMWO6HxUUcoq91Owlj
	 kB/BieRDLPzRZ1/xO4GBopkkZ3VjrwnDvB8nWvXW+Dvcu+6A8xCgn/Goi75U790mMkZKA
	 0tLZIZ5/vXnTyijUB7EAVBMb9U96YKweovdYWEtq8H+gB9GU23Q1ZXw0g4X7QNOD4pFK+
	 IvCOYDhDOTF4X9WFPLQb8dDeKemwfZflGjf1Ffaadj98lA9dp4IDy21rlGdcMc35JR6RX
	 Jb7IDSkWZiHhiuNRJObvVr0F5XDIr1uJrocgtpK4QtU/18aPD4JUHmS0gwARHOFGYyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qspcDoOn;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5094A606A33F
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 11:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5094A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qspcDoOn
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92134c4592dso5369596d6.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 03:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901183; x=1797505983; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dEsf4do5TSGbL5kezaLaoy1HS8VCVXjcFI76NvmG6tw=;
        b=qspcDoOnG9VD/QZKJAsjdEGiZMhIHTIg8YSGg9HXXg3ZH9nMU7Uqvm2waSSg4w/CNm
         Ezhjr0y9CLW7/zaJd9BtoKXYzYnN4wZQyHZtGCSFkohV36r1ZuKPhgfbCh/hDSKXBWUM
         1mjM4yPTHzsJwiBgcA6z8mj3LEPAk5bJPWcaIHS7eY4u/nP6vt85v2j+hi89x3Sw1fDh
         QblX+4HTLgj7edmuKEjQ1mK3K+wi78GdfaHLmTBwId7bNjwNu/DJzb/gbpKnDzJ0X/uM
         +hnSMClkEpM8/fCVQXWKCpjkM4/HZ8VIX6jLzRXcT70u64ItdFF5J9Cy11J6ie1CpMEe
         mBMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901183; x=1797505983;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEsf4do5TSGbL5kezaLaoy1HS8VCVXjcFI76NvmG6tw=;
        b=xHws83nfy1LvX5MPlg0rru34eX3G/s2dmEuZeCOoP1uh65+3s+smOepIUVOoC3m+qd
         wWkmoEfa1Uu7IaDW8OulJl6jWwN6d128p1kHTz4NhRqao43SvFAwm7K12+Zu4/P9k4u5
         PAzf+XZ3cbcAlirmiqi0zpGO0OmUxADVbWGQ+hzKs3+WvJBBO2Sdsz/T6Fya4CAnqQbU
         sngtMEXqf/Ouf07F15SPq8XROy4TOkhdnRKRIPcAmpaxBpxEwMl8QmaZ3HW0/m445CPg
         uLJZZLOQCb6RGMja7BWDPrtz6n0gFv3rtUe2aKr5qMRXEFHPHo0DOkYeRtUQZR+kIVBl
         ZkCw==
X-Gm-Message-State: APuU4Z/Ahd377JBWufXk/8lm005CTZIjBYLZRGC9VL5gOaX9uOjc/wnM
	zjPpGAIw2QfZ3wbGpU9m5ahk5ahYxlYin9Lw/zXUdJuYVsocN7Q/6PJdSgXmCtzZ
X-Gm-Gg: AZFdTZcjDxOijiy/JoYXFozSBdFehzMicA5dnur4HK5hyJ0Mu0zdq5Ze7svDfudbsdx
	xtjhgnCQNF895LpZ+1HZaHb6qnAhu38XHieVWBSq0af+CRE3ZiWQEpX7vbf5EBe0y6h1WITLr3S
	S/7sPL8n/9o5m5PhbwnZpZA9kLj/Q2JwVkK6ktst9hkE6PrPA8XL0ziFZqwKFp3jGWUJj8p+fKI
	S92tg/GNx+kmopYV5Ws9JvwX9iwsnOkGBgoLYuIGGrfKG3MDXtw4mRCxpFBN8lRr7UKBVmhqnrW
	8qx7OZmTMVP66ZVdZYQv3kQZP3JAUaDWHXtyhI+s61jDQzbeWpyUG2sD7QzpF8FMpjNe3lcBeiV
	IVIafzZXIpUrwDfBDjyhvrqSZFYOg88pWyV8z3oYrQt14i5FIta1zL4k+Wmjg1tunnX7efgjeAV
	MJDS5BeDabqTm1IQYTBBs7PyN9o3b8T3WJoZaB4YpBww1GNrNBOs1ut8u6nT7cOF/qzG4UPxiu+
	T28PuJQd++sg4kWHDMQAPngJNrbI8P0PISfS6cb5MZmqBXd6D0U75CcwVZjfgyy9AGt46rqyJBz
	APRKCBBZRipI2glQGjQWt+Q5lSnb9q+pXkY=
X-Received: by 2002:a05:622a:552:b0:54b:e2e4:247b with SMTP id d75a77b69052e-55e7da68131mr79330321cf.59.1796901183000;
        Thu, 10 Dec 2026 03:13:03 -0800 (PST)
Received: from [127.0.0.1] ([172.203.100.132])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c46d5ccsm45022021cf.20.2026.12.10.03.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:13:02 -0800 (PST)
Message-Id: <9aed723545ae7096f6a93954fe19d696712427d6.1796901180.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2329.git.1796901180.gitgitgadget@gmail.com>
References: <pull.2329.git.1796901180.gitgitgadget@gmail.com>
From: "Matthew John Cheetham via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 11:12:59 +0000
Subject: [PATCH/RFC 2/3] transport: add safe.host to restrict remote hosts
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
    Matthew John Cheetham <mjcheetham@outlook.com>,
    Matthew John Cheetham <mjcheetham@outlook.com>

From: Matthew John Cheetham <mjcheetham@outlook.com>

There is no way to limit which remote hosts Git will talk to.
protocol.allow can restrict *how* Git connects, but once a protocol
such as ssh is allowed, a remote URL, whether typed by the user,
recorded in .gitmodules or produced by url.<base>.insteadOf, can point
Git at any host. Environments that want to make sure source code only
travels to and from known hosting services, e.g. an organisation's
GitHub or Azure DevOps instance, have to resort to network-level
controls.

Introduce a multi-valued safe.host setting, modelled on
safe.directory, that lists the hosts Git may connect to. When it is
unset every host is allowed, preserving today's behaviour. Like the
other safe.* settings it is only read from protected configuration, so
that a repository cannot widen (or narrow) the list for itself.

Entries take the form "[<scheme>://]<host>[:<port>]". The scheme and
port are optional and match anything when omitted, so that trusting a
host is simply a matter of naming it, while "https://example.com" or
"on-prem-tfs:8080" can be used to be more specific. Requiring a scheme
would make the common case more verbose, and would leave scp-like ssh
URLs, which have no scheme, awkward to describe. Treating a missing
port as "the scheme's default port" was considered too, but the trust
being expressed is in the host, and users are unlikely to expect
"example.com" to reject ssh://example.com:2222. Host names accept the
same single-component '*' wildcard as http.<url>.*, plus a bare '*'
to match any host so that e.g. "https://*" can require HTTPS without
naming hosts.

Enforce the setting for the git and ssh transports in git_connect(),
where the host and port have already been parsed out of the URL, just
before connecting. HTTP is left to a following commit, as curl may be
redirected to other hosts behind our back. Other remote helpers are
not covered, since Git cannot know where they connect; protocol.allow
remains the tool for those.

Signed-off-by: Matthew John Cheetham <mjcheetham@outlook.com>
---
 Documentation/config/safe.adoc |  52 ++++++++
 connect.c                      |  35 +++++
 t/meson.build                  |   1 +
 t/t5816-safe-host.sh           | 218 +++++++++++++++++++++++++++++++
 transport.c                    | 227 +++++++++++++++++++++++++++++++++
 transport.h                    |  32 +++++
 6 files changed, 565 insertions(+)
 create mode 100755 t/t5816-safe-host.sh

diff --git a/Documentation/config/safe.adoc b/Documentation/config/safe.adoc
index 99fbfc0618..42d6bd6d1d 100644
--- a/Documentation/config/safe.adoc
+++ b/Documentation/config/safe.adoc
@@ -68,3 +68,55 @@ which id the original user has.
 If that is not what you would prefer and want git to only trust
 repositories that are owned by root instead, then you can remove
 the `SUDO_UID` variable from root's environment before invoking git.
+
+safe.host::
+	These config entries specify the remote hosts that Git is allowed
+	to connect to, e.g. when cloning, fetching or pushing. If
+	`safe.host` is not set, Git connects to any host. Once it is set,
+	Git refuses to connect to a host that does not match one of the
+	entries.
++
+Each entry has the form `[<scheme>://]<host>[:<port>]`:
++
+--
+* `<host>` is a host name or IP address, matched case-insensitively.
+  IPv6 addresses must be enclosed in square brackets, e.g. `[::1]`.
+  A dot-separated component consisting only of `*` matches exactly one
+  component of the host name, so `*.example.com` matches
+  `git.example.com`, but neither `example.com` nor `a.b.example.com`.
+  A `<host>` of `*` matches any host.
+* `<scheme>`, if given, limits the entry to connections made using
+  that URL scheme, e.g. `https` or `ssh`. Without it, the entry matches
+  connections made using any scheme. Remote URLs of the scp-like form
+  `[<user>@]<host>:<path>` use the `ssh` scheme.
+* `<port>`, if given, limits the entry to connections to that port.
+  Without it, the entry matches connections to any port. If the remote
+  URL does not specify a port, the default port for its scheme is
+  assumed, e.g. 443 for `https` or 22 for `ssh`.
+--
++
+For example, `example.com` allows connections to `example.com` using
+any scheme and port, `https://example.com` allows only HTTPS
+connections to it, `on-prem-tfs:8080` allows connections to
+`on-prem-tfs` on port 8080 only, and `https://*` allows HTTPS
+connections to any host. Entries with any other form, e.g. containing a
+user name or a path, are ignored with a warning.
++
+This is a multi-valued setting, i.e. you can add more than one host via
+`git config --add`. To reset the list of safe hosts (e.g. to override
+any such hosts specified in the system config), add a `safe.host`
+entry with an empty value. If no entries follow it, Git will refuse to
+connect to any remote host. Setting `safe.host` to `*` allows
+connections to all hosts, as if it had not been set at all.
++
+This config setting is only respected in protected configuration (see
+<<SCOPES>>). This prevents untrusted repositories from tampering with this
+value.
++
+Repositories on the local filesystem, including those accessed via
+`file://` URLs, are not subject to this check. Neither are remote
+helpers (see linkgit:gitremote-helpers[7]), as Git cannot know which
+hosts they connect to; use `protocol.allow` to restrict them instead.
+For `ssh`, the host checked is the one named in the remote URL, before
+any aliasing performed by the SSH client's own configuration. Proxies,
+e.g. those configured via `core.gitProxy`, are not checked.
diff --git a/connect.c b/connect.c
index 87d2e8bccd..5ae3758623 100644
--- a/connect.c
+++ b/connect.c
@@ -799,6 +799,28 @@ static char *host_end(char **hoststart, int removebrackets)
 #define STR_(s)	# s
 #define STR(s)	STR_(s)
 
+/*
+ * Die unless safe.host allows connecting to "userandhost" (which may
+ * carry a "user@" prefix) on "port" (NULL for the scheme's default).
+ */
+static void check_host_allowed(const char *scheme, const char *userandhost,
+			       const char *port)
+{
+	const char *host = strrchr(userandhost, '@');
+
+	/*
+	 * No host name contains a '/', but OpenSSH parses a destination
+	 * like "ssh://user@host:port" as a URI, port and all, which would
+	 * slip past the port check below.
+	 */
+	if (strchr(userandhost, '/') && safe_hosts_restricted())
+		die(_("connecting to ssh host '%s' is not allowed by safe.host"),
+		    userandhost);
+
+	transport_check_host_allowed(scheme, host ? host + 1 : userandhost,
+				     port ? strtoul(port, NULL, 10) : 0);
+}
+
 static void get_host_and_port(char **host, const char **port)
 {
 	char *colon, *end;
@@ -815,6 +837,17 @@ static void get_host_and_port(char **host, const char **port)
 	}
 }
 
+static void check_hostandport_allowed(const char *scheme,
+				      const char *hostandport)
+{
+	char *host = xstrdup(hostandport);
+	const char *port = NULL;
+
+	get_host_and_port(&host, &port);
+	check_host_allowed(scheme, host, port);
+	free(host);
+}
+
 static void enable_keepalive(int sockfd)
 {
 	int ka = 1;
@@ -1294,6 +1327,7 @@ static struct child_process *git_connect_git(int fd[2], char *hostandport,
 		target_host = xstrdup(hostandport);
 
 	transport_check_allowed("git");
+	check_hostandport_allowed("git", hostandport);
 	if (strchr(target_host, '\n') || strchr(path, '\n'))
 		die(_("newline is forbidden in git:// hosts and repo paths"));
 
@@ -1531,6 +1565,7 @@ struct child_process *git_connect(int fd[2], const char *url,
 				strbuf_release(&cmd);
 				return NULL;
 			}
+			check_host_allowed("ssh", ssh_host, port);
 			conn->trace2_child_class = "transport/ssh";
 			fill_ssh_args(conn, ssh_host, port, version, flags);
 		} else {
diff --git a/t/meson.build b/t/meson.build
index ae7479a98e..818d0bfafb 100644
--- a/t/meson.build
+++ b/t/meson.build
@@ -779,6 +779,7 @@ integration_tests = [
   't5813-proto-disable-ssh.sh',
   't5814-proto-disable-ext.sh',
   't5815-submodule-protos.sh',
+  't5816-safe-host.sh',
   't5900-repo-selection.sh',
   't6000-rev-list-misc.sh',
   't6001-rev-list-graft.sh',
diff --git a/t/t5816-safe-host.sh b/t/t5816-safe-host.sh
new file mode 100755
index 0000000000..51a54a54da
--- /dev/null
+++ b/t/t5816-safe-host.sh
@@ -0,0 +1,218 @@
+#!/bin/sh
+
+test_description='safe.host restricts the remote hosts Git connects to'
+
+. ./test-lib.sh
+
+test_expect_success 'setup' '
+	test_commit one &&
+	git init --bare repo.git &&
+	git push repo.git HEAD &&
+
+	write_script ssh-wrapper <<-\EOF &&
+	echo "$*" >>"$TRASH_DIRECTORY/ssh-log"
+	# Ignore the host and port; the command is the last argument.
+	for cmd
+	do
+		:
+	done
+	cd "$TRASH_DIRECTORY" &&
+	eval "$cmd"
+	EOF
+	GIT_SSH="$PWD/ssh-wrapper" &&
+	GIT_SSH_VARIANT=ssh &&
+	export GIT_SSH GIT_SSH_VARIANT TRASH_DIRECTORY
+'
+
+# Usage: check_safe_hosts (allow|deny) <url> [<safe.host entry>...]
+#
+# Configure each given entry in the global config, and then check that
+# "git ls-remote <url>" is allowed to connect, or is denied before it
+# even tries to.
+check_safe_hosts () {
+	expect=$1 &&
+	url=$2 &&
+	shift 2 &&
+	test_when_finished "git config --global --unset-all safe.host || :" &&
+	{ git config --global --unset-all safe.host || :; } &&
+	for entry in "$@"
+	do
+		git config --global --add safe.host "$entry" || return 1
+	done &&
+	rm -f ssh-log &&
+	case "$expect" in
+	allow)
+		git ls-remote "$url" >out &&
+		test_grep refs/heads/ out
+		;;
+	deny)
+		test_must_fail git ls-remote "$url" 2>err &&
+		test_grep "is not allowed by safe.host" err &&
+		test_path_is_missing ssh-log
+		;;
+	esac
+}
+
+test_expect_success 'all hosts are allowed when safe.host is unset' '
+	check_safe_hosts allow "ssh://host.example.com$PWD/repo.git"
+'
+
+test_expect_success 'listed host is allowed' '
+	check_safe_hosts allow "ssh://host.example.com$PWD/repo.git" \
+		other.example.com host.example.com
+'
+
+test_expect_success 'unlisted host is denied' '
+	check_safe_hosts deny "ssh://evil.example.com$PWD/repo.git" \
+		host.example.com
+'
+
+test_expect_success 'denial names the connection and suggests how to allow it' '
+	test_when_finished "git config --global --unset-all safe.host" &&
+	git config --global safe.host host.example.com &&
+	test_must_fail git clone "ssh://evil.example.com$PWD/repo.git" 2>err &&
+	test_grep "connecting to .ssh://evil.example.com. is not allowed by safe.host" err &&
+	test_grep "git config --global --add safe.host ssh://evil.example.com$" err &&
+	test_must_fail git ls-remote "evil.example.com:repo.git" 2>err &&
+	test_grep "git config --global --add safe.host ssh://evil.example.com$" err &&
+	test_must_fail git ls-remote "ssh://evil.example.com:22$PWD/repo.git" 2>err &&
+	test_grep "git config --global --add safe.host ssh://evil.example.com$" err &&
+	test_must_fail git ls-remote "ssh://evil.example.com:2222$PWD/repo.git" 2>err &&
+	test_grep "git config --global --add safe.host ssh://evil.example.com:2222$" err &&
+	test_must_fail git ls-remote "ssh://[::2]$PWD/repo.git" 2>err &&
+	test_grep "git config --global --add safe.host .ssh://\[::2\].$" err
+'
+
+test_expect_success 'denial names the scheme when only other schemes are allowed' '
+	test_must_fail git -c safe.host=git://host.example.com \
+		ls-remote "ssh://host.example.com$PWD/repo.git" 2>err &&
+	test_grep "connecting to .ssh://host.example.com. is not allowed by safe.host" err
+'
+
+test_expect_success 'hosts are matched case-insensitively' '
+	check_safe_hosts allow "ssh://Host.Example.COM$PWD/repo.git" \
+		HOST.example.com
+'
+
+test_expect_success 'scp-like syntax is matched as ssh' '
+	check_safe_hosts allow "git@host.example.com:repo.git" \
+		ssh://host.example.com:22 &&
+	check_safe_hosts deny "git@evil.example.com:repo.git" \
+		host.example.com
+'
+
+test_expect_success 'scheme limits the entry to that scheme' '
+	check_safe_hosts allow "ssh://host.example.com$PWD/repo.git" \
+		ssh://host.example.com &&
+	check_safe_hosts deny "ssh://host.example.com$PWD/repo.git" \
+		https://host.example.com &&
+	check_safe_hosts deny "git://host.example.com/repo.git" \
+		ssh://host.example.com
+'
+
+test_expect_success 'entry without a port matches any port' '
+	check_safe_hosts allow "ssh://host.example.com:2222$PWD/repo.git" \
+		host.example.com &&
+	check_safe_hosts allow "[host.example.com:2222]:repo.git" \
+		host.example.com
+'
+
+test_expect_success 'entry with a port matches only that port' '
+	check_safe_hosts allow "ssh://host.example.com:2222$PWD/repo.git" \
+		host.example.com:2222 &&
+	check_safe_hosts allow "[host.example.com:2222]:repo.git" \
+		host.example.com:2222 &&
+	check_safe_hosts deny "ssh://host.example.com$PWD/repo.git" \
+		host.example.com:2222 &&
+	check_safe_hosts allow "ssh://host.example.com$PWD/repo.git" \
+		host.example.com:22 &&
+	check_safe_hosts deny "git://host.example.com:9419/repo.git" \
+		host.example.com:9418
+'
+
+test_expect_success 'wildcard matches exactly one host component' '
+	check_safe_hosts allow "ssh://git.example.com$PWD/repo.git" \
+		"*.example.com" &&
+	check_safe_hosts deny "ssh://example.com$PWD/repo.git" \
+		"*.example.com" &&
+	check_safe_hosts deny "ssh://a.b.example.com$PWD/repo.git" \
+		"*.example.com"
+'
+
+test_expect_success 'wildcard host matches any host' '
+	check_safe_hosts allow "ssh://host.example.com$PWD/repo.git" \
+		"ssh://*" &&
+	check_safe_hosts deny "ssh://host.example.com$PWD/repo.git" \
+		"https://*"
+'
+
+test_expect_success 'IPv6 literals must be bracketed' '
+	check_safe_hosts allow "ssh://[::1]$PWD/repo.git" "[::1]" &&
+	check_safe_hosts allow "ssh://[::1]:2222$PWD/repo.git" "[::1]:2222" &&
+	check_safe_hosts deny "ssh://[::1]$PWD/repo.git" "[::2]"
+'
+
+test_expect_success 'ssh destinations that look like URIs are denied' '
+	check_safe_hosts deny "ssh://ssh://u@[host.example.com:2222]$PWD/repo.git" \
+		"*:22" &&
+	check_safe_hosts deny "ssh://[ssh://u@host.example.com:2222]$PWD/repo.git" \
+		"*:22"
+'
+
+test_expect_success 'invalid entries are ignored with a warning' '
+	test_when_finished "git config --global --unset-all safe.host" &&
+	for entry in host.example.com/repo.git user@host.example.com \
+		host.example.com: host.example.com:0 host.example.com:65536 \
+		"[::1" ::1 "://host.example.com"
+	do
+		git config --global --add safe.host "$entry" || return 1
+	done &&
+	test_must_fail git ls-remote "ssh://host.example.com$PWD/repo.git" 2>err &&
+	test_grep "is not allowed by safe.host" err &&
+	for entry in host.example.com/repo.git user@host.example.com \
+		host.example.com: host.example.com:0 host.example.com:65536 \
+		"[::1" ::1 "://host.example.com"
+	do
+		test_grep -F "ignoring invalid safe.host entry $SQ$entry$SQ" err ||
+		return 1
+	done
+'
+
+test_expect_success 'trailing slash is tolerated' '
+	check_safe_hosts allow "ssh://host.example.com$PWD/repo.git" \
+		ssh://host.example.com/
+'
+
+test_expect_success '"*" allows all hosts' '
+	check_safe_hosts allow "ssh://host.example.com$PWD/repo.git" \
+		other.example.com "*"
+'
+
+test_expect_success 'empty value resets the list' '
+	check_safe_hosts deny "ssh://host.example.com$PWD/repo.git" \
+		"*" host.example.com "" &&
+	check_safe_hosts allow "ssh://host.example.com$PWD/repo.git" \
+		"*" "" host.example.com &&
+	check_safe_hosts deny "ssh://other.example.com$PWD/repo.git" \
+		"*" "" host.example.com
+'
+
+test_expect_success 'safe.host is respected on the command line' '
+	test_must_fail git -c safe.host=host.example.com \
+		ls-remote "ssh://evil.example.com$PWD/repo.git" 2>err &&
+	test_grep "is not allowed by safe.host" err
+'
+
+test_expect_success 'safe.host is ignored in repository config' '
+	test_config safe.host other.example.com &&
+	check_safe_hosts allow "ssh://host.example.com$PWD/repo.git" &&
+	check_safe_hosts deny "ssh://other.example.com$PWD/repo.git" \
+		host.example.com
+'
+
+test_expect_success 'local repositories are not affected' '
+	check_safe_hosts allow repo.git "" &&
+	check_safe_hosts allow "file://$PWD/repo.git" ""
+'
+
+test_done
diff --git a/transport.c b/transport.c
index 4491443b28..8d3fb508c8 100644
--- a/transport.c
+++ b/transport.c
@@ -19,6 +19,8 @@
 #include "refspec.h"
 #include "branch.h"
 #include "url.h"
+#include "urlmatch.h"
+#include "quote.h"
 #include "submodule.h"
 #include "strbuf.h"
 #include "string-list.h"
@@ -1208,6 +1210,231 @@ void transport_check_allowed(const char *type)
 		die(_("transport '%s' not allowed"), type);
 }
 
+struct safe_host {
+	char *scheme;	/* NULL matches any scheme */
+	char *host;	/* "*" matches any host */
+	unsigned int port; /* 0 matches any port */
+};
+
+static struct {
+	int initialized;
+	/* -1 until the first safe.host entry is seen */
+	int allow_all;
+	struct safe_host *entries;
+	size_t nr, alloc;
+} safe_hosts;
+
+static void clear_safe_hosts(void)
+{
+	for (size_t i = 0; i < safe_hosts.nr; i++) {
+		free(safe_hosts.entries[i].scheme);
+		free(safe_hosts.entries[i].host);
+	}
+	safe_hosts.nr = 0;
+}
+
+static char *xmemdupz_tolower(const char *s, size_t len)
+{
+	char *ret = xmemdupz(s, len);
+
+	for (char *p = ret; *p; p++)
+		*p = tolower(*p);
+	return ret;
+}
+
+/*
+ * Parse a safe.host entry of the form "[<scheme>://]<host>[:<port>]",
+ * where <host> may be a bracketed IPv6 literal. A single trailing '/'
+ * is tolerated so that copy-pasted URLs like "https://example.com/"
+ * work, but anything else (paths, user names, queries) is rejected.
+ */
+static int parse_safe_host(const char *value, struct safe_host *out)
+{
+	const char *scheme_end, *host, *host_end, *p;
+	unsigned long port = 0;
+
+	scheme_end = strstr(value, "://");
+	if (scheme_end) {
+		if (scheme_end == value)
+			return -1;
+		for (p = value; p < scheme_end; p++)
+			if (!is_urlschemechar(p == value, *p))
+				return -1;
+		host = scheme_end + 3;
+	} else {
+		host = value;
+	}
+
+	if (*host == '[') {
+		host_end = strchr(++host, ']');
+		if (!host_end)
+			return -1;
+		p = host_end + 1;
+	} else {
+		host_end = host + strcspn(host, ":/");
+		p = host_end;
+	}
+
+	if (host_end == host ||
+	    host + strcspn(host, "@?#[]/ \t") < host_end)
+		return -1;
+
+	if (*p == ':') {
+		char *end;
+
+		if (!isdigit(*++p))
+			return -1;
+		errno = 0;
+		port = strtoul(p, &end, 10);
+		if (errno || !port || port > 65535)
+			return -1;
+		p = end;
+	}
+
+	if (*p == '/')
+		p++;
+	if (*p)
+		return -1;
+
+	out->scheme = scheme_end ?
+		xmemdupz_tolower(value, scheme_end - value) : NULL;
+	out->host = xmemdupz_tolower(host, host_end - host);
+	out->port = port;
+	return 0;
+}
+
+static int safe_hosts_cb(const char *key, const char *value,
+			 const struct config_context *ctx UNUSED,
+			 void *data UNUSED)
+{
+	struct safe_host entry;
+
+	if (strcmp(key, "safe.host"))
+		return 0;
+
+	if (safe_hosts.allow_all < 0)
+		safe_hosts.allow_all = 0;
+
+	if (!value || !*value) {
+		clear_safe_hosts();
+		safe_hosts.allow_all = 0;
+	} else if (!strcmp(value, "*")) {
+		safe_hosts.allow_all = 1;
+	} else if (parse_safe_host(value, &entry)) {
+		warning(_("ignoring invalid safe.host entry '%s'"), value);
+	} else {
+		ALLOC_GROW(safe_hosts.entries, safe_hosts.nr + 1,
+			   safe_hosts.alloc);
+		safe_hosts.entries[safe_hosts.nr++] = entry;
+	}
+
+	return 0;
+}
+
+static void read_safe_hosts(void)
+{
+	if (safe_hosts.initialized)
+		return;
+	safe_hosts.initialized = 1;
+	safe_hosts.allow_all = -1;
+
+	git_protected_config(safe_hosts_cb, NULL);
+
+	/* No safe.host configured at all means every host is allowed. */
+	if (safe_hosts.allow_all < 0)
+		safe_hosts.allow_all = 1;
+}
+
+static unsigned int default_port(const char *scheme)
+{
+	if (!strcmp(scheme, "http"))
+		return 80;
+	if (!strcmp(scheme, "https"))
+		return 443;
+	if (!strcmp(scheme, "ftp"))
+		return 21;
+	if (!strcmp(scheme, "ftps"))
+		return 990;
+	if (!strcmp(scheme, "ssh"))
+		return 22;
+	if (!strcmp(scheme, "git"))
+		return DEFAULT_GIT_PORT;
+	return 0;
+}
+
+int safe_hosts_restricted(void)
+{
+	read_safe_hosts();
+	return !safe_hosts.allow_all;
+}
+
+int is_host_allowed(const char *scheme, const char *host, unsigned int port)
+{
+	size_t len = strlen(host);
+	char *lower;
+	int ret = 0;
+
+	if (!safe_hosts_restricted())
+		return 1;
+
+	if (len >= 2 && host[0] == '[' && host[len - 1] == ']') {
+		host++;
+		len -= 2;
+	}
+	lower = xmemdupz_tolower(host, len);
+
+	if (!port)
+		port = default_port(scheme);
+
+	for (size_t i = 0; i < safe_hosts.nr; i++) {
+		const struct safe_host *e = &safe_hosts.entries[i];
+
+		if (e->scheme && strcmp(e->scheme, scheme))
+			continue;
+		if (e->port && e->port != port)
+			continue;
+		if (strcmp(e->host, "*") &&
+		    !urlmatch_host(lower, len, e->host, strlen(e->host)))
+			continue;
+
+		ret = 1;
+		break;
+	}
+
+	free(lower);
+	return ret;
+}
+
+void format_safe_host_entry(struct strbuf *buf, const char *scheme,
+			    const char *host, unsigned int port)
+{
+	strbuf_addf(buf, "%s://", scheme);
+	if (strchr(host, ':') && *host != '[')
+		strbuf_addf(buf, "[%s]", host);
+	else
+		strbuf_addstr(buf, host);
+	if (port && port != default_port(scheme))
+		strbuf_addf(buf, ":%u", port);
+}
+
+void transport_check_host_allowed(const char *scheme, const char *host,
+				  unsigned int port)
+{
+	struct strbuf entry = STRBUF_INIT, quoted = STRBUF_INIT;
+
+	if (is_host_allowed(scheme, host, port))
+		return;
+
+	format_safe_host_entry(&entry, scheme, host, port);
+	sq_quote_buf_pretty(&quoted, entry.buf);
+
+	die(_("connecting to '%s' is not allowed by safe.host\n"
+	      "To allow such connections, call:\n"
+	      "\n"
+	      "\tgit config --global --add safe.host %s"),
+	    entry.buf, quoted.buf);
+}
+
 static struct transport_vtable bundle_vtable = {
 	.get_refs_list	= get_refs_from_bundle,
 	.fetch_refs	= fetch_refs_from_bundle,
diff --git a/transport.h b/transport.h
index cb262ee3da..b2dc05778e 100644
--- a/transport.h
+++ b/transport.h
@@ -8,6 +8,7 @@
 #include "connect.h"
 
 struct fetch_object_info_results;
+struct strbuf;
 
 struct git_transport_options {
 	unsigned thin : 1;
@@ -189,6 +190,37 @@ int is_transport_allowed(const char *type, int from_user);
  */
 void transport_check_allowed(const char *type);
 
+/*
+ * Returns 1 if safe.host limits the hosts Git may connect to, or 0 if
+ * every host is allowed.
+ */
+int safe_hosts_restricted(void);
+
+/*
+ * Check whether the safe.host configuration permits connecting to
+ * "host" on "port" using the URL scheme "scheme" (e.g. "https" or
+ * "ssh"). A "port" of 0 means the default port for "scheme". "host"
+ * must not include any "user@" prefix; IPv6 literals may be given
+ * with or without surrounding brackets.
+ */
+int is_host_allowed(const char *scheme, const char *host, unsigned int port);
+
+/*
+ * Append to "buf" the narrowest safe.host entry that allows connecting
+ * to "host" on "port" using "scheme", with the same meaning of the
+ * arguments as for is_host_allowed(), e.g. "https://example.com" or
+ * "ssh://[::1]:2222". The port is omitted if it is the scheme's default.
+ */
+void format_safe_host_entry(struct strbuf *buf, const char *scheme,
+			    const char *host, unsigned int port);
+
+/*
+ * Like is_host_allowed(), but die() with advice on how to allow the
+ * connection if it is not allowed.
+ */
+void transport_check_host_allowed(const char *scheme, const char *host,
+				  unsigned int port);
+
 /* Transport options which apply to git:// and scp-style URLs */
 
 /* The program to use on the remote side to send a pack */
-- 
gitgitgadget

