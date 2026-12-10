Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901185;
	b=CQMnzr82A393kZvTLD18gl9uDdZX4jHu+Co7ilB49DsbKmXpX3sq4kb9/fLmGfislO14
	 yE2vNuG4tHtDOFchlCprIZaKsyIWzvRquJDK299yq8Zc+kyNmNhtv9wuiKtQ/t6CumSOL
	 epB8t0AZ411/ZdmpInW5P8hDBVD2h+JEE9/R+yA34hTEvfAMheRf4qFPbxemrBP4k252i
	 c+qvGwI8UDKrs+YhhrV8C0bm5njSVApJwpldgvHBbI8p+Sl5GQjzUGfQQP2EaNN7pYIJL
	 Lnrfi01tYFlE7oQ9DU1M+o2OoD8qieVTWisgYi1Ff7r00UZmyCepQb4ySlkDQrBCvKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=MiYtpAYHIkd/56lRqW/LxLs5eyvbaYeakVZxXjrhB94=;
	b=qjF1C7b56Tz8p4afvnN+xXrEdOO149jovjSDiWy3xjM+ZaUu7qWHeUoWGJZ4AL2BlaXX
	 HiwOXjObe7JViU1nrAka8Am04y81YIuYIqq59iXnsBc8fgtZPqvgKmKbYDf/7u5gp/0l5
	 FQ+8/PrDIK1lhIWdEFao7ivPsLDu/CDRIujcgp3DghflY+YlByyphNB6sx4N6txa8+wuF
	 0dkJ69h4EV3tp95BZFO/HvUFav6iP+xJQ/4Y7t6CfOG0MfDURVQiUI9674j+94ANT+60H
	 II2UqJen9iGwWC8q1D0hhtw+B+8pM1wcm0CwbTBmSFTzzIJUlpSAc2RUb/YSvkbL6IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzkTOK6o;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37813606A32D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 11:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37813606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzkTOK6o
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-945e6d9ceeaso196260885a.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 03:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901184; x=1797505984; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MiYtpAYHIkd/56lRqW/LxLs5eyvbaYeakVZxXjrhB94=;
        b=hzkTOK6oHq2/DuJEdd1Hix2cxVptoXn1rlLcyr9XCkEz8i16npceKIOIlhCdMr6Xuy
         psSBOe0oyS0U9sWdMhyoT9r7KXCTeoGr+FJOqUI4QhDFmxqpqdAPTpk8rshFSAFFZFkY
         JIQTKUJ9AWbbk9qwIP8NnndVEc5HOKke7OxosDsV1QSeJ4JjQ3Co0htmSIIpzlu19twm
         pTNYg8iLjhSfI3pxBhmb9rlzTUO5/xUrkKKOdRLJN6wjSBJkAU63beWOrxoL/MG5AP/4
         a5WmONO/12oR5kuQaYWZ6WJgo420vZMQnbsjRx5a9BRGZFIXBNXg5Bs3LTk13KIKEe71
         A3xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901184; x=1797505984;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MiYtpAYHIkd/56lRqW/LxLs5eyvbaYeakVZxXjrhB94=;
        b=iAl/eELWg0o+OjnftYek6JuNaQNjDwFmSLkPb3iL5+Mqb1rgkWf1jYvuy2ziFh/aoW
         BGFW0DAWXan2gcRG63JmlhngmRv+9HJDFUNfh21deC7ItPOZXtMgpnBoZVI3DV6NXtZ1
         FxuMhe73Oe3vBtTnMI4xQMpv0c+COKVMAqXfB++lOXrb40+HMqJBjQsFv+YrMbR1idQh
         Eyj5EpAVFbFVCWmKPD9Oga+4VKs+C5alY+MSV+G8RUKlyxALFPIgMLdaHioya+RDCGmT
         0lN9iLMLhMDBdY3zFcC/D9R6HclzHcYtP9CSPMUsREZkQnTQ6Pw0sivs9NRLaMyIyP+i
         RCzQ==
X-Gm-Message-State: APuU4Z/yLFvr0bhuVsKMuKk35sGZZ3YzQ1j+DAIHho5+BOnIPtFGDdj4
	ZZ0R/UePZk/HJSP5kKWOuH6e5zf0u4cvlszHiUFaOZ2JrF1bGO59X9aRg2amjSQ9
X-Gm-Gg: AZFdTZdWHUibSU+EnqhF9d6lmRpa/FNCmDfi8LRHi53kjQs+00/mN2uiIko4fqIe95g
	+Zp4UoYmnwH7cHcEHHv4osFI1RF254CdDaYXT9vUnPpyD4fkF2CXdAqGkzOHIEsxajbu8BQUBFT
	3fcr0BxxtN7dFiMLmFieZh6jWVUtsIOtqE/zN6FiVfzNpkDBF4FbYKk+DdNclQ3OAiMv9P22BbW
	lvTzXvL5cPQ3h4GIU1l5uISBKxA78ZRcfQqJf/KYlZf5ZCHlCkytWT4Afs0zjfIPzjmSNUKvAJO
	XidAwfbYwDPdZZiQsbOP3ZFHKUTlFKG0MD9ZMgeHowS/HWO5WVd3VHZu7/iY7aTJnwroXkihVys
	bco7DrnDSlZp7yNQtEZiBlUU+lZfYy4xCloePZEJ8Q9d7W/HO/mUQFGVqDcqXgkpaIDq/q2Swvq
	r2tp9kHeQ8RtKU9AZiK1zFOXxkl9kC57xPpEUK/psydKTQ+DVxu7RrJSUz6VFq6fnlZpxE0B+87
	KpQuMLaOQFp5rdhjm/ir+QXLNrnGYabjZP70cpY86oGjHxwhj2BLBHh1YZUf7MkywRBQb7+R1VW
	supjSZzQTsGXkfc10z6PGgFh7SPrpwv1CRc=
X-Received: by 2002:a05:620a:4096:b0:944:192:85f1 with SMTP id af79cd13be357-94ac2f84998mr1032474485a.48.1796901183921;
        Thu, 10 Dec 2026 03:13:03 -0800 (PST)
Received: from [127.0.0.1] ([172.203.100.132])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4466312sm416097385a.36.2026.12.10.03.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:13:03 -0800 (PST)
Message-Id: <46685ac38e9eb110b5ae07300b75fccead56be11.1796901180.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2329.git.1796901180.gitgitgadget@gmail.com>
References: <pull.2329.git.1796901180.gitgitgadget@gmail.com>
From: "Matthew John Cheetham via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 11:13:00 +0000
Subject: [PATCH/RFC 3/3] http: enforce safe.host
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

The previous commit taught the git and ssh transports to refuse to
connect to hosts not listed in safe.host. HTTP needs more care, as
the URL handed to the remote helper is only where the conversation
starts: curl may follow redirects to other hosts (for the initial
request by default, or for any request with http.followRedirects set
to true), and the dumb HTTP walker can be pointed at other hosts via
http-alternates.

Check the remote URL up front in http_init(), so that a disallowed
remote fails before any connection is attempted, with the same advice
the native transports give. This also covers the other callers of
http_init(), such as "git http-fetch" downloading packfile URIs, and
bundle URIs fetched through the remote helper.

For everything else, have curl call back to check its effective URL:

 - CURLOPT_SOCKOPTFUNCTION runs after curl creates each socket but
   before it connects it, so a redirect to a disallowed host is
   refused before any TCP or TLS traffic (and so before any client
   certificate is presented). Unlike CURLOPT_OPENSOCKETFUNCTION it
   does not require us to create the socket ourselves, which would
   not mix well with our socket() wrapper on Windows.

 - CURLOPT_PREREQFUNCTION runs before each request is sent. This
   catches requests that curl sends over a connection it reuses, e.g.
   one to an HTTP proxy, where no new socket is created.

The callbacks are only installed when safe.host restricts the allowed
hosts, so the default configuration is unaffected. Name resolution of
a disallowed redirect target can still happen, as there is no hook
that sees every lookup (e.g. those satisfied from curl's DNS cache).

CURLOPT_PREREQFUNCTION needs libcurl 7.80.0, which is newer than the
oldest version we support. Rather than letting redirects slip through
reused connections when built against, or running with, an older
libcurl, do not follow redirects at all in that case when safe.host
is restricted. This breaks setups that rely on redirects, but only for
users who opted into safe.host, and fails closed.

Check http-alternates explicitly as well, so that an alternate on a
disallowed host is skipped with a warning, just like one using a
disallowed protocol, rather than surfacing as a failed request.

Signed-off-by: Matthew John Cheetham <mjcheetham@outlook.com>
---
 Documentation/config/http.adoc |   3 +-
 Documentation/config/safe.adoc |  19 +++--
 git-curl-compat.h              |   7 ++
 http-walker.c                  |   5 ++
 http.c                         | 141 +++++++++++++++++++++++++++++++++
 http.h                         |   6 ++
 t/lib-httpd/apache.conf        |   1 +
 t/meson.build                  |   1 +
 t/t5817-safe-host-http.sh      |  98 +++++++++++++++++++++++
 9 files changed, 275 insertions(+), 6 deletions(-)
 create mode 100755 t/t5817-safe-host-http.sh

diff --git a/Documentation/config/http.adoc b/Documentation/config/http.adoc
index 59f96351f6..85e011ee4b 100644
--- a/Documentation/config/http.adoc
+++ b/Documentation/config/http.adoc
@@ -415,7 +415,8 @@ http.followRedirects::
 	the initial request to a remote, but not for subsequent
 	follow-up HTTP requests. Since git uses the redirected URL as
 	the base for the follow-up requests, this is generally
-	sufficient. The default is `initial`.
+	sufficient. The default is `initial`. Redirects to hosts not
+	allowed by `safe.host` are refused regardless of this setting.
 
 http.<url>.*::
 	Any of the http.* options above can be applied selectively to some URLs.
diff --git a/Documentation/config/safe.adoc b/Documentation/config/safe.adoc
index 42d6bd6d1d..6c13e7a8a9 100644
--- a/Documentation/config/safe.adoc
+++ b/Documentation/config/safe.adoc
@@ -115,8 +115,17 @@ value.
 +
 Repositories on the local filesystem, including those accessed via
 `file://` URLs, are not subject to this check. Neither are remote
-helpers (see linkgit:gitremote-helpers[7]), as Git cannot know which
-hosts they connect to; use `protocol.allow` to restrict them instead.
-For `ssh`, the host checked is the one named in the remote URL, before
-any aliasing performed by the SSH client's own configuration. Proxies,
-e.g. those configured via `core.gitProxy`, are not checked.
+helpers (see linkgit:gitremote-helpers[7]) other than Git's own helpers
+for `http`, `https`, `ftp` and `ftps`, as Git cannot know which hosts
+they connect to; use `protocol.allow` to restrict them instead. For
+`ssh`, the host checked is the one named in the remote URL, before any
+aliasing performed by the SSH client's own configuration. Proxies,
+e.g. those configured via `http.proxy` or `core.gitProxy`, are not
+checked.
++
+For HTTP(S), the host of each redirect (see `http.followRedirects`) and
+of each `http-alternates` entry is checked as well, before Git connects
+or sends any request to it. If Git was built with, or is running
+against, a libcurl older than 7.80.0, it cannot check every request
+that follows a redirect, and so does not follow redirects at all when
+`safe.host` limits the allowed hosts.
diff --git a/git-curl-compat.h b/git-curl-compat.h
index c72a2a766c..667a122a02 100644
--- a/git-curl-compat.h
+++ b/git-curl-compat.h
@@ -60,6 +60,13 @@
 #define GIT_CURL_HAVE_CURL_EASY_HEADER 1
 #endif
 
+/**
+ * CURLOPT_PREREQFUNCTION was added in 7.80.0, released in November 2021.
+ */
+#if LIBCURL_VERSION_NUM >= 0x075000
+#define GIT_CURL_HAVE_CURLOPT_PREREQFUNCTION 1
+#endif
+
 /**
  * CURLOPT_PROTOCOLS_STR and CURLOPT_REDIR_PROTOCOLS_STR were added in 7.85.0,
  * released in August 2022.
diff --git a/http-walker.c b/http-walker.c
index 4f50dd9b8d..fc7e153a5a 100644
--- a/http-walker.c
+++ b/http-walker.c
@@ -196,6 +196,11 @@ static int is_alternate_allowed(const char *url)
 		warning("ignoring alternate with restricted protocol: %s", url);
 		return 0;
 	}
+	if (!http_is_url_allowed(url, 1)) {
+		warning(_("ignoring alternate on host not allowed by safe.host: %s"),
+			url);
+		return 0;
+	}
 
 	return 1;
 }
diff --git a/http.c b/http.c
index 1db5f7a69a..20fc85d2ee 100644
--- a/http.c
+++ b/http.c
@@ -1125,6 +1125,125 @@ static void proto_list_append(struct strbuf *list, const char *proto)
 	strbuf_addstr(list, proto);
 }
 
+static int parse_url_host(const char *url, char **scheme, char **host,
+			  unsigned int *port)
+{
+	struct url_info info;
+
+	if (!url_normalize(url, &info))
+		return -1;
+
+	*scheme = xmemdupz(info.url, info.scheme_len);
+	*host = xmemdupz(info.url + info.host_off, info.host_len);
+	*port = info.port_len ? strtoul(info.url + info.port_off, NULL, 10) : 0;
+	free(info.url);
+	return 0;
+}
+
+int http_is_url_allowed(const char *url, int quiet)
+{
+	char *scheme, *host;
+	unsigned int port;
+	int ret;
+
+	if (!safe_hosts_restricted())
+		return 1;
+
+	if (parse_url_host(url, &scheme, &host, &port) < 0) {
+		if (!quiet)
+			error(_("unable to determine host for safe.host check"));
+		return 0;
+	}
+
+	ret = is_host_allowed(scheme, host, port);
+	if (!ret && !quiet) {
+		struct strbuf entry = STRBUF_INIT;
+
+		format_safe_host_entry(&entry, scheme, host, port);
+		error(_("connecting to '%s' is not allowed by safe.host"),
+		      entry.buf);
+		strbuf_release(&entry);
+	}
+
+	free(scheme);
+	free(host);
+	return ret;
+}
+
+static int check_effective_url(CURL *curl)
+{
+	static char *last_reported;
+	char *effective_url = NULL;
+	const char *url;
+
+	if (curl_easy_getinfo(curl, CURLINFO_EFFECTIVE_URL,
+			      &effective_url) != CURLE_OK)
+		effective_url = NULL;
+	url = effective_url ? effective_url : "";
+	if (http_is_url_allowed(url, 1))
+		return 1;
+
+	/* curl may try several addresses for one URL; complain only once */
+	if (!last_reported || strcmp(last_reported, url)) {
+		http_is_url_allowed(url, 0);
+		free(last_reported);
+		last_reported = xstrdup(url);
+	}
+	return 0;
+}
+
+/*
+ * curl calls this after creating each socket, but before connecting it,
+ * so that we never connect to a host that safe.host does not allow,
+ * e.g. when following a redirect.
+ */
+static int check_safe_hosts_sockopt(void *curl, curl_socket_t fd UNUSED,
+				    curlsocktype purpose UNUSED)
+{
+	return check_effective_url(curl) ? CURL_SOCKOPT_OK : CURL_SOCKOPT_ERROR;
+}
+
+#ifdef GIT_CURL_HAVE_CURLOPT_PREREQFUNCTION
+/*
+ * curl calls this before sending each request, which also covers those
+ * sent over a reused connection, e.g. to a proxy, where no new socket
+ * is created.
+ */
+static int check_safe_hosts_prereq(void *curl,
+				   char *conn_primary_ip UNUSED,
+				   char *conn_local_ip UNUSED,
+				   int conn_primary_port UNUSED,
+				   int conn_local_port UNUSED)
+{
+	return check_effective_url(curl) ?
+		CURL_PREREQFUNC_OK : CURL_PREREQFUNC_ABORT;
+}
+#endif
+
+/*
+ * Install the safe.host callbacks on "curl". Their data pointers must
+ * be set to each handle duplicated from it; see get_active_slot().
+ */
+static void init_safe_hosts_callbacks(CURL *curl)
+{
+	int vets_every_request = 0;
+
+	curl_easy_setopt(curl, CURLOPT_SOCKOPTFUNCTION,
+			 check_safe_hosts_sockopt);
+#ifdef GIT_CURL_HAVE_CURLOPT_PREREQFUNCTION
+	vets_every_request = curl_easy_setopt(curl, CURLOPT_PREREQFUNCTION,
+					      check_safe_hosts_prereq) == CURLE_OK;
+#endif
+
+	/*
+	 * Without CURLOPT_PREREQFUNCTION (at build or run time), curl
+	 * could follow a redirect to another host over a connection it
+	 * reuses, e.g. one to a proxy, without asking us. Follow none.
+	 */
+	if (!vets_every_request)
+		http_follow_config = HTTP_FOLLOW_NONE;
+}
+
 static long get_curl_allowed_protocols(int from_user, struct strbuf *list)
 {
 	long bits = 0;
@@ -1446,6 +1565,17 @@ void http_init(struct remote *remote, const char *url, int proactive_auth)
 	char *normalized_url;
 	struct urlmatch_config config = URLMATCH_CONFIG_INIT;
 
+	if (safe_hosts_restricted()) {
+		char *scheme, *host;
+		unsigned int port;
+
+		if (parse_url_host(url, &scheme, &host, &port) < 0)
+			die(_("unable to determine host for safe.host check"));
+		transport_check_host_allowed(scheme, host, port);
+		free(scheme);
+		free(host);
+	}
+
 	config.section = "http";
 	config.key = NULL;
 	config.collect_fn = http_options;
@@ -1567,6 +1697,8 @@ void http_init(struct remote *remote, const char *url, int proactive_auth)
 	set_from_env(&http_retry_status_codes, "GIT_HTTP_RETRY_STATUS_CODES");
 
 	curl_default = get_curl_handle();
+	if (safe_hosts_restricted())
+		init_safe_hosts_callbacks(curl_default);
 }
 
 void http_cleanup(void)
@@ -1667,6 +1799,15 @@ struct active_request_slot *get_active_slot(void)
 		slot->curl = curl_easy_duphandle(curl_default);
 		if (!slot->curl)
 			die("curl_easy_duphandle failed");
+		if (safe_hosts_restricted()) {
+			/* point the callbacks at this handle, not curl_default */
+			curl_easy_setopt(slot->curl, CURLOPT_SOCKOPTDATA,
+					 slot->curl);
+#ifdef GIT_CURL_HAVE_CURLOPT_PREREQFUNCTION
+			curl_easy_setopt(slot->curl, CURLOPT_PREREQDATA,
+					 slot->curl);
+#endif
+		}
 		curl_session_count++;
 	}
 
diff --git a/http.h b/http.h
index ec96b6d2c7..95ef3dec1c 100644
--- a/http.h
+++ b/http.h
@@ -68,6 +68,12 @@ void step_active_slots(void);
 void http_init(struct remote *remote, const char *url,
 	       int proactive_auth);
 void http_cleanup(void);
+
+/*
+ * Returns 1 if safe.host allows connecting to the host named in "url",
+ * or 0 otherwise, in which case an error is reported unless "quiet".
+ */
+int http_is_url_allowed(const char *url, int quiet);
 struct curl_slist *http_copy_default_headers(void);
 
 extern long int git_curl_ipresolve;
diff --git a/t/lib-httpd/apache.conf b/t/lib-httpd/apache.conf
index 4149fc1078..1515572f8c 100644
--- a/t/lib-httpd/apache.conf
+++ b/t/lib-httpd/apache.conf
@@ -205,6 +205,7 @@ RewriteRule ^/smart-redir-temp/(.*)$ /smart/$1 [R=302]
 RewriteRule ^/smart-redir-auth/(.*)$ /auth/smart/$1 [R=301]
 RewriteRule ^/smart-redir-limited/(.*)/info/refs$ /smart/$1/info/refs [R=301]
 RewriteRule ^/ftp-redir/(.*)$ ftp://localhost:1000/$1 [R=302]
+RewriteRule ^/smart-redir-localhost/(.*)$ %{REQUEST_SCHEME}://localhost:%{SERVER_PORT}/smart/$1 [R=302]
 
 RewriteRule ^/loop-redir/x-x-x-x-x-x-x-x-x-x-x-x-x-x-x-x-x-x-x-x-(.*) /$1 [R=302]
 RewriteRule ^/loop-redir/(.*)$ /loop-redir/x-$1 [R=302]
diff --git a/t/meson.build b/t/meson.build
index 818d0bfafb..5ca8d684fb 100644
--- a/t/meson.build
+++ b/t/meson.build
@@ -780,6 +780,7 @@ integration_tests = [
   't5814-proto-disable-ext.sh',
   't5815-submodule-protos.sh',
   't5816-safe-host.sh',
+  't5817-safe-host-http.sh',
   't5900-repo-selection.sh',
   't6000-rev-list-misc.sh',
   't6001-rev-list-graft.sh',
diff --git a/t/t5817-safe-host-http.sh b/t/t5817-safe-host-http.sh
new file mode 100755
index 0000000000..67761d2e3c
--- /dev/null
+++ b/t/t5817-safe-host-http.sh
@@ -0,0 +1,98 @@
+#!/bin/sh
+
+test_description='safe.host restricts the hosts Git connects to over HTTP'
+
+. ./test-lib.sh
+. "$TEST_DIRECTORY"/lib-httpd.sh
+start_httpd
+
+# Without CURLOPT_PREREQFUNCTION, Git cannot check where a redirect leads
+# before following it, and so does not follow any.
+test_lazy_prereq CURL_PREREQFUNCTION '
+	curl_version=$(git version --build-options | sed -n "s/^libcurl: //p") &&
+	test -n "$curl_version" &&
+	lowest=$(printf "%s\n" 7.80.0 "$curl_version" |
+		 sort -t. -k1,1n -k2,2n -k3,3n | head -n 1) &&
+	test "$lowest" = 7.80.0
+'
+
+test_expect_success 'setup' '
+	test_commit one &&
+	git init --bare "$HTTPD_DOCUMENT_ROOT_PATH/repo.git" &&
+	git push "$HTTPD_DOCUMENT_ROOT_PATH/repo.git" HEAD
+'
+
+test_expect_success 'listed host is allowed' '
+	git -c safe.host=127.0.0.1 ls-remote "$HTTPD_URL/smart/repo.git" >out &&
+	test_grep refs/heads/ out
+'
+
+test_expect_success 'unlisted host is denied before connecting' '
+	test_must_fail git -c safe.host=example.com \
+		ls-remote "$HTTPD_URL/smart/never-requested.git" 2>err &&
+	test_grep "connecting to .$HTTPD_URL. is not allowed by safe.host" err &&
+	test_grep "git config --global --add safe.host $HTTPD_URL$" err &&
+	test_grep ! never-requested "$HTTPD_ROOT_PATH/access.log"
+'
+
+test_expect_success 'scheme and port are checked' '
+	git -c safe.host="$HTTPD_PROTO://127.0.0.1:$LIB_HTTPD_PORT" \
+		ls-remote "$HTTPD_URL/smart/repo.git" &&
+	test_must_fail git -c safe.host=127.0.0.1:1 \
+		ls-remote "$HTTPD_URL/smart/repo.git" 2>err &&
+	test_grep "connecting to .$HTTPD_URL. is not allowed by safe.host" err &&
+	test_must_fail git -c safe.host=ssh://127.0.0.1 \
+		ls-remote "$HTTPD_URL/smart/repo.git" 2>err &&
+	test_grep "connecting to .$HTTPD_URL. is not allowed by safe.host" err
+'
+
+test_expect_success 'redirect to another host is followed by default' '
+	git ls-remote "$HTTPD_URL/smart-redir-localhost/repo.git" >out &&
+	test_grep refs/heads/ out
+'
+
+test_expect_success CURL_PREREQFUNCTION 'redirect to listed host is followed' '
+	git -c safe.host=127.0.0.1 -c safe.host=localhost \
+		ls-remote "$HTTPD_URL/smart-redir-localhost/repo.git" >out &&
+	test_grep refs/heads/ out
+'
+
+test_expect_success 'redirect to unlisted host is denied' '
+	test_must_fail git -c safe.host=127.0.0.1 \
+		ls-remote "$HTTPD_URL/smart-redir-localhost/repo.git" 2>err &&
+	if test_have_prereq CURL_PREREQFUNCTION
+	then
+		test_grep "connecting to .$HTTPD_PROTO://localhost:$LIB_HTTPD_PORT. is not allowed by safe.host" err
+	fi
+'
+
+test_expect_success !CURL_PREREQFUNCTION 'redirects are not followed' '
+	test_must_fail git -c safe.host=127.0.0.1 \
+		ls-remote "$HTTPD_URL/smart-redir-perm/repo.git"
+'
+
+test_expect_success CURL_PREREQFUNCTION 'http-alternates on unlisted hosts are ignored' '
+	victim=$HTTPD_DOCUMENT_ROOT_PATH/victim.git &&
+	git init --bare "$victim" &&
+	git -C "$victim" --work-tree=. commit --allow-empty -m secret &&
+	git -C "$victim" repack -ad &&
+	git -C "$victim" update-server-info &&
+	oid=$(git -C "$victim" rev-parse HEAD) &&
+
+	evil=$HTTPD_DOCUMENT_ROOT_PATH/evil.git &&
+	git init --template= --bare "$evil" &&
+	mkdir "$evil/info" &&
+	# do this by hand to avoid object existence check
+	printf "%s\\t%s\\n" $oid refs/heads/main >"$evil/info/refs" &&
+	echo "$HTTPD_PROTO://localhost:$LIB_HTTPD_PORT/dumb/victim.git/objects" \
+		>"$evil/objects/info/http-alternates" &&
+
+	test_must_fail git -c http.followRedirects=true -c safe.host=127.0.0.1 \
+		clone "$HTTPD_URL/dumb/evil.git" evil-denied 2>err &&
+	test_grep "ignoring alternate on host not allowed by safe.host" err &&
+	git -c http.followRedirects=true \
+		-c safe.host=127.0.0.1 -c safe.host=localhost \
+		clone "$HTTPD_URL/dumb/evil.git" evil-allowed
+'
+
+test_done
-- 
gitgitgadget
