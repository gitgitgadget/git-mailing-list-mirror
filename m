Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883971;
	b=U6MD/H5094ttK5fy+TKBpO1xwhTw4Sb0gNctAUuwapDl1cThi5PH8/BNW1WksvJqDrXF
	 mSNobX7YKI+dC6u3MQGBS0efarGMoSX7vUh0dr7NrfblLkzDAG0ea4dj3dteg8H4P/t70
	 Jj2N6XEfHMI9I/fOQwNxEpc2D7EAE0YTAaTvy8sW1Lrg0BzyXXGAXGkCpevtaBMsy6Ic7
	 fv5L+2fWgi8VirDfy4VqTdlWeXDR/+rIdJ2OoOroF6XlU+2JjHBophyX09XBsh91yhD79
	 GoOr1aZNYxqzjIXj+5lEuB8RUsu7Fo64HiPsZxzW73iRkjYpZByrd1zy23djWg3P9Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=ueIg3UvuBH2JhtMMiCbxzHCHo23VgcGkOJ332SQA9jk=;
	b=05h0r1QfZC4dGrccfPyMSR0dNAm6PfmNqBJ8twTlkQm9PP/814AtuP5e3VKPgwGD8nTi
	 fuWblxWHzy3+zPy66vp4TiHC9WFbniUjhrY0SPTkS6xZdwusIH/susrdDGi79VmWUeN4U
	 6TvZ+swGMx4MW7rO/8YqqnQAzngej2SGtstOuMSgsdSOq+onloxFHr2rPazSzLDbGKGH+
	 E4VxVJwMgZ0+OqJpTq6Xw3WZ6nSwFRJVTYV1ihnA7bn1koiTto545i4nSSPyG5GucSrIn
	 35/QocyGSF1KR1Kp5F0vncDq8nOLkBzOKrAIUBFSvebFWSzEblXJoA9r2Gvy8odjlFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQOnzgSO;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05BE606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 20:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQOnzgSO
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86662cef137so64613a34.0
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797883969; x=1798488769; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ueIg3UvuBH2JhtMMiCbxzHCHo23VgcGkOJ332SQA9jk=;
        b=WQOnzgSObNumXaz+YBN/HBC6Nc4sPPJs5g0Y6NEA3im0OBs9dKcfa5mXQc+P5WENwO
         mmbwhUOOsAM1bY0J2S6GVpveEcbrsP5n4XoxZ8/Qrgdf0CmYnpOdbESP4e/qiJWrmlcK
         SjdtPN3YbLrSLMWlpMg19GGxU6Dv18OdT+0cWXrTTkvcbr+Kt+u5ZcXl3tDQKld5ujXP
         tEDbadOUFakUd9Tp+BUZ5VpdGNrBIhIYbKicQD2f9zTSBAkwudYf+qJYuzfwK7waX6+8
         PbNHpEKgN5VNkQ74DhpMEgqSePQoHGZfUVMAiCZ1xcMVrXAT6l4Q3/3MqS1DLaV25Lm6
         p39Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883969; x=1798488769;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ueIg3UvuBH2JhtMMiCbxzHCHo23VgcGkOJ332SQA9jk=;
        b=H9F6GJABnjcabA+Le7Q2fmPxbL8JtxUjcbeKNIQ8LjrvFXF3T58ELGGkCLzUGAILcF
         aTxN0VpC1O3m5D7qORY+2vH8Nhkm+yCtpOmV84tnx3nQR0zIkwmrNGSXU57PRzB/HFHE
         nQeTZudX9AIv0xmcW2bpHiXKT150icVCRcTq7+3iSi3saElG7jjUK4RH1+vGvufGTZWx
         RXiWlQAscYRbYiY1Y7oAdklZKCvZH8PIKqfrTY8MHLgQWYcaflky1ntci6S7l2k5hYu9
         /b8O4nHOZ08FpbUaT5epN7NpWzgc2+JVrk004T/3rDjX14P27qL7/tlTNr3NIYISR+13
         J0tw==
X-Gm-Message-State: AB4q+uH/7rX4FSXIPPNBklQQO9VtS2p20ZUNnnIMmm3aLymzW+KndMpp
	FEzQmdwnAhukpBMYGKvH3tk+ACbTwkGKakgZSaZUkWjmiXHTyugpN/gimPN5LQ==
X-Gm-Gg: AZFdTZcsrZDDCMyEcXfwMRScubLiBcyPq3qNB++ZHZrbfEqgM4b/LpEje83MDYPvh23
	JBT//xOLEDQArIC5uZ8+Y6XdmfXuHilEBTNK/hLDgb8Mh9fbzFNQrj23AS+2lXcOo7vv/cj4+/B
	zpOhKr3YYwns/+hcIVszQUt4NZ2U/KipAGiKhY6m1O5tN99IIEBmc9jwO6+8AJqOtWm8GJ2ei6I
	391a7OG3SnbYdxuu3t/q7vqhlwTpC+hRMmxjqsQ4alDlLl0oQxMPBDy1y7JdbgpR/8hHQOOdcOV
	xj/Mi7Df79tom9ZVffPEUsm7q9sf227J0BMF+F9TJYW/0bqFpgS9K4l9aZ2RjwzIQ+fT2SzTVKl
	BZ20odD83i6w7XHVcKn/VxTaoD2Se8cRSE8fouxwUhqJlksdlKkdP0EcQ3snLMsrg9sar+t+0FA
	TNvlUadQaaTN4dC0DS3Dkx4C6M7HuQrk/xZcvV5fAL/n5r/FEWDVza5lgOlojl9pHs2BzyZjEG+
	TOPxFc3e9rGt1L++dRV/f93pm8Rn1s1EsV2YVJFQPWZukukRheJyczG8t3v7Dffyz7uJw2JxyZJ
	J+oxpWLtoiSMVYeey/UKIBqg1FuufH/vH4K+NlkeAC/KMlBDtKdDPoFO2xWoCvbBbvSGH5pVJA=
	=
X-Received: by 2002:a05:6830:25c2:b0:864:4cf7:f4e9 with SMTP id 46e09a7af769-8664e5353f1mr6216995a34.2.1797883969184;
        Mon, 21 Dec 2026 12:12:49 -0800 (PST)
Received: from [127.0.0.1] ([20.29.63.138])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d200eb5sm9294252a34.20.2026.12.21.12.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:12:48 -0800 (PST)
Message-Id: <pull.2387.git.1797883967949.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 20:12:47 +0000
Subject: [PATCH] doc: config/http: wrap config variable headers in backticks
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
Cc: =?UTF-8?Q?Jean-No=C3=ABl?= Avila <jn.avila@free.fr>,
    Ravi Mistry <rmistry@google.com>,
    Ravi Mistry <rmistry@google.com>

From: Ravi Mistry <rmistry@google.com>

None of the 45 configuration variable headers in
Documentation/config/http.adoc use backtick markup, unlike converted
files in the same directory such as log.adoc and grep.adoc.

Wrap every variable entry header in Documentation/config/http.adoc in
backticks, as suggested during the review of rm/http-retry-improvements
[1]. tools/generate-configlist.sh already strips surrounding backticks,
so config-list.h is unchanged.

[1] https://lore.kernel.org/git/xmqqik2d63cc.fsf@gitster.g/

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Ravi Mistry <rmistry@google.com>
---
    doc: config/http: wrap config variable headers in backticks
    
    Small #leftoverbits follow-up to Junio's review note on
    rm/http-retry-improvements
    (https://lore.kernel.org/git/xmqqik2d63cc.fsf@gitster.g/).

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2387%2Frmistry%2Fdoc-http-config-backticks-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2387/rmistry/doc-http-config-backticks-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2387

 Documentation/config/http.adoc | 90 +++++++++++++++++-----------------
 1 file changed, 45 insertions(+), 45 deletions(-)

diff --git a/Documentation/config/http.adoc b/Documentation/config/http.adoc
index 9c8828afed..2764ab3854 100644
--- a/Documentation/config/http.adoc
+++ b/Documentation/config/http.adoc
@@ -1,4 +1,4 @@
-http.proxy::
+`http.proxy`::
 	Override the HTTP proxy, normally configured using the 'http_proxy',
 	'https_proxy', and 'all_proxy' environment variables (see `curl(1)`). In
 	addition to the syntax understood by curl, it is possible to specify a
@@ -13,7 +13,7 @@ modify, transform, or buffer the request or response in any way.  Proxies which
 are not completely transparent are known to cause various forms of breakage
 with Git.
 
-http.proxyAuthMethod::
+`http.proxyAuthMethod`::
 	Set the method with which to authenticate against the HTTP proxy. This
 	only takes effect if the configured proxy string contains a user name part
 	(i.e. is of the form 'user@host' or 'user@host:port'). This can be
@@ -34,28 +34,28 @@ http.proxyAuthMethod::
 * `ntlm` - NTLM authentication (compare the --ntlm option of `curl(1)`)
 --
 
-http.proxySSLCert::
+`http.proxySSLCert`::
 	The pathname of a file that stores a client certificate to use to authenticate
 	with an HTTPS proxy. Can be overridden by the `GIT_PROXY_SSL_CERT` environment
 	variable.
 
-http.proxySSLKey::
+`http.proxySSLKey`::
 	The pathname of a file that stores a private key to use to authenticate with
 	an HTTPS proxy. Can be overridden by the `GIT_PROXY_SSL_KEY` environment
 	variable.
 
-http.proxySSLCertPasswordProtected::
+`http.proxySSLCertPasswordProtected`::
 	Enable Git's password prompt for the proxy SSL certificate.  Otherwise OpenSSL
 	will prompt the user, possibly many times, if the certificate or private key
 	is encrypted. Can be overridden by the `GIT_PROXY_SSL_CERT_PASSWORD_PROTECTED`
 	environment variable.
 
-http.proxySSLCAInfo::
+`http.proxySSLCAInfo`::
 	Pathname to the file containing the certificate bundle that should be used to
 	verify the proxy with when using an HTTPS proxy. Can be overridden by the
 	`GIT_PROXY_SSL_CAINFO` environment variable.
 
-http.emptyAuth::
+`http.emptyAuth`::
 	Attempt authentication without seeking a username or password.  This
 	can be used to attempt GSS-Negotiate authentication without specifying
 	a username in the URL, as libcurl normally requires a username for
@@ -72,7 +72,7 @@ http.emptyAuth::
   work.
 --
 
-http.proactiveAuth::
+`http.proactiveAuth`::
 	Attempt authentication without first making an unauthenticated attempt and
 	receiving a 401 response. This can be used to ensure that all requests are
 	authenticated. If `http.emptyAuth` is set to true, this value has no effect.
@@ -92,7 +92,7 @@ Note that TLS should always be used with this configuration, since otherwise it
 is easy to accidentally expose plaintext credentials if Basic authentication
 is selected.
 
-http.delegation::
+`http.delegation`::
 	Control GSSAPI credential delegation. The delegation is disabled
 	by default in libcurl since version 7.21.7. Set parameter to tell
 	the server what it is allowed to delegate when it comes to user
@@ -106,7 +106,7 @@ http.delegation::
 --
 
 
-http.extraHeader::
+`http.extraHeader`::
 	Pass an additional HTTP header when communicating with a server.  If
 	more than one such entry exists, all of them are added as extra
 	headers.  To allow overriding the settings inherited from the system
@@ -121,7 +121,7 @@ tools negatively; note that modern credential helpers can implement any
 reasonable method of authentication, including Bearer. See
 linkgit:gitcredentials[7] for more information.
 
-http.cookieFile::
+`http.cookieFile`::
 	The pathname of a file containing previously stored cookie lines,
 	which should be used
 	in the Git http session, if they match the server. The file format
@@ -133,12 +133,12 @@ http.cookieFile::
 	NOTE that the file specified with http.cookieFile is used only as
 	input unless http.saveCookies is set.
 
-http.saveCookies::
+`http.saveCookies`::
 	If set, store cookies received during requests to the file specified by
 	http.cookieFile. Has no effect if http.cookieFile is unset, or set to
 	an empty string.
 
-http.version::
+`http.version`::
 	Use the specified HTTP protocol version when communicating with a server.
 	If you want to force the default. The available and default version depend
 	on libcurl. Currently the possible values of
@@ -147,7 +147,7 @@ http.version::
 	- HTTP/2
 	- HTTP/1.1
 
-http.curloptResolve::
+`http.curloptResolve`::
 	Hostname resolution information that will be used first by
 	libcurl when sending HTTP requests.  This information should
 	be in one of the following formats:
@@ -163,7 +163,7 @@ allow easy overriding of all the settings inherited from the
 system config, an empty value will reset all resolution
 information to the empty list.
 
-http.sslVersion::
+`http.sslVersion`::
 	The SSL version to use when negotiating an SSL connection, if you
 	want to force the default.  The available and default version
 	depend on whether libcurl was built against NSS or OpenSSL and the
@@ -187,7 +187,7 @@ To force git to use libcurl's default ssl version and ignore any
 explicit http.sslversion option, set `GIT_SSL_VERSION` to the
 empty string.
 
-http.sslCipherList::
+`http.sslCipherList`::
   A list of SSL ciphers to use when negotiating an SSL connection.
   The available ciphers depend on whether libcurl was built against
   NSS or OpenSSL and the particular configuration of the crypto
@@ -200,50 +200,50 @@ To force git to use libcurl's default cipher list and ignore any
 explicit http.sslCipherList option, set `GIT_SSL_CIPHER_LIST` to the
 empty string.
 
-http.sslVerify::
+`http.sslVerify`::
 	Whether to verify the SSL certificate when fetching or pushing
 	over HTTPS. Defaults to true. Can be overridden by the
 	`GIT_SSL_NO_VERIFY` environment variable.
 
-http.sslCert::
+`http.sslCert`::
 	File containing the SSL certificate when fetching or pushing
 	over HTTPS. Can be overridden by the `GIT_SSL_CERT` environment
 	variable.
 
-http.sslKey::
+`http.sslKey`::
 	File containing the SSL private key when fetching or pushing
 	over HTTPS. Can be overridden by the `GIT_SSL_KEY` environment
 	variable.
 
-http.sslCertPasswordProtected::
+`http.sslCertPasswordProtected`::
 	Enable Git's password prompt for the SSL certificate.  Otherwise
 	OpenSSL will prompt the user, possibly many times, if the
 	certificate or private key is encrypted.  Can be overridden by the
 	`GIT_SSL_CERT_PASSWORD_PROTECTED` environment variable.
 
-http.sslCAInfo::
+`http.sslCAInfo`::
 	File containing the certificates to verify the peer with when
 	fetching or pushing over HTTPS. Can be overridden by the
 	`GIT_SSL_CAINFO` environment variable.
 
-http.sslCAPath::
+`http.sslCAPath`::
 	Path containing files with the CA certificates to verify the peer
 	with when fetching or pushing over HTTPS. Can be overridden
 	by the `GIT_SSL_CAPATH` environment variable.
 
-http.sslBackend::
+`http.sslBackend`::
 	Name of the SSL backend to use (e.g. "openssl" or "schannel").
 	This option is ignored if cURL lacks support for choosing the SSL
 	backend at runtime.
 
-http.sslCertType::
+`http.sslCertType`::
 	Type of client certificate used when fetching or pushing over HTTPS.
 	"PEM", "DER" are supported when using openssl or gnutls backends. "P12"
 	is supported on "openssl", "schannel", "securetransport", and gnutls 8.11+.
 	See also libcurl `CURLOPT_SSLCERTTYPE`. Can be overridden by the
 	`GIT_SSL_CERT_TYPE` environment variable.
 
-http.sslKeyType::
+`http.sslKeyType`::
 	Type of client private key used when fetching or pushing over HTTPS. (e.g.
 	"PEM", "DER", or "ENG"). Only applicable when using "openssl" backend. "DER"
 	is not supported with openssl. Particularly useful when set to "ENG" for
@@ -251,7 +251,7 @@ http.sslKeyType::
 	See also libcurl `CURLOPT_SSLKEYTYPE`. Can be overridden by the
 	`GIT_SSL_KEY_TYPE` environment variable.
 
-http.schannelCheckRevoke::
+`http.schannelCheckRevoke`::
 	Used to enforce or disable certificate revocation checks in cURL
 	when http.sslBackend is set to "schannel". Defaults to `true` if
 	unset. Only necessary to disable this if Git consistently errors
@@ -259,7 +259,7 @@ http.schannelCheckRevoke::
 	certificate. This option is ignored if cURL lacks support for
 	setting the relevant SSL option at runtime.
 
-http.schannelUseSSLCAInfo::
+`http.schannelUseSSLCAInfo`::
 	As of cURL v7.60.0, the Secure Channel backend can use the
 	certificate bundle provided via `http.sslCAInfo`, but that would
 	override the Windows Certificate Store. Since this is not desirable
@@ -267,7 +267,7 @@ http.schannelUseSSLCAInfo::
 	when the `schannel` backend was configured via `http.sslBackend`,
 	unless `http.schannelUseSSLCAInfo` overrides this behavior.
 
-http.pinnedPubkey::
+`http.pinnedPubkey`::
 	Public key of the https service. It may either be the filename of
 	a PEM or DER encoded public key file or a string starting with
 	'sha256//' followed by the base64 encoded sha256 hash of the
@@ -275,7 +275,7 @@ http.pinnedPubkey::
 	exit with an error if this option is set but not supported by
 	cURL.
 
-http.sslTry::
+`http.sslTry`::
 	Attempt to use AUTH SSL/TLS and encrypted data transfers
 	when connecting via regular FTP protocol. This might be needed
 	if the FTP server requires it for security reasons or you wish
@@ -283,17 +283,17 @@ http.sslTry::
 	Default is false since it might trigger certificate verification
 	errors on misconfigured servers.
 
-http.maxRequests::
+`http.maxRequests`::
 	How many HTTP requests to launch in parallel. Can be overridden
 	by the `GIT_HTTP_MAX_REQUESTS` environment variable. Default is 5.
 
-http.minSessions::
+`http.minSessions`::
 	The number of curl sessions (counted across slots) to be kept across
 	requests. They will not be ended with curl_easy_cleanup() until
 	http_cleanup() is invoked. If USE_CURL_MULTI is not defined, this
 	value will be capped at 1. Defaults to 1.
 
-http.postBuffer::
+`http.postBuffer`::
 	Maximum size in bytes of the buffer used by smart HTTP
 	transports when POSTing data to the remote system.
 	For requests larger than this buffer size, HTTP/1.1 and
@@ -309,33 +309,33 @@ for most push problems, but can increase memory consumption
 significantly since the entire buffer is allocated even for small
 pushes.
 
-http.lowSpeedLimit::
-http.lowSpeedTime::
+`http.lowSpeedLimit`::
+`http.lowSpeedTime`::
 	If the HTTP transfer speed, in bytes per second, is less than
 	'http.lowSpeedLimit' for longer than 'http.lowSpeedTime' seconds,
 	the transfer is aborted.
 	Can be overridden by the `GIT_HTTP_LOW_SPEED_LIMIT` and
 	`GIT_HTTP_LOW_SPEED_TIME` environment variables.
 
-http.keepAliveIdle::
+`http.keepAliveIdle`::
 	Specifies how long in seconds to wait on an idle connection
 	before sending TCP keepalive probes (if supported by the OS). If
 	unset, curl's default value is used. Can be overridden by the
 	`GIT_HTTP_KEEPALIVE_IDLE` environment variable.
 
-http.keepAliveInterval::
+`http.keepAliveInterval`::
 	Specifies how long in seconds to wait between TCP keepalive
 	probes (if supported by the OS). If unset, curl's default value
 	is used. Can be overridden by the `GIT_HTTP_KEEPALIVE_INTERVAL`
 	environment variable.
 
-http.keepAliveCount::
+`http.keepAliveCount`::
 	Specifies how many TCP keepalive probes to send before giving up
 	and terminating the connection (if supported by the OS). If
 	unset, curl's default value is used. Can be overridden by the
 	`GIT_HTTP_KEEPALIVE_COUNT` environment variable.
 
-http.retryAfter::
+`http.retryAfter`::
 	Initial wait time in seconds before retrying when a server returns
 	a retryable HTTP status code without a Retry-After header. The
 	set of retryable status codes is configured by
@@ -357,7 +357,7 @@ http.retryAfter::
 	See also `http.maxRetries`, `http.maxRetryTime`, and
 	`http.retryStatusCodes`.
 
-http.maxRetries::
+`http.maxRetries`::
 	Maximum number of times to retry after receiving a retryable HTTP
 	status code. The set of retryable status codes is configured by
 	`http.retryStatusCodes`, which includes only HTTP 429 (Too Many
@@ -368,7 +368,7 @@ http.maxRetries::
 	See also `http.retryAfter`, `http.maxRetryTime`, and
 	`http.retryStatusCodes`.
 
-http.maxRetryTime::
+`http.maxRetryTime`::
 	Maximum time in seconds to wait for a single retry attempt when
 	handling a retryable HTTP status code. The set of retryable
 	status codes is configured by `http.retryStatusCodes`, which
@@ -383,7 +383,7 @@ http.maxRetryTime::
 	variable. See also `http.retryAfter`, `http.maxRetries`, and
 	`http.retryStatusCodes`.
 
-http.retryStatusCodes::
+`http.retryStatusCodes`::
 	Comma- or whitespace-separated list of HTTP status codes (in the
 	400..599 range) that should be retried up to `http.maxRetries`
 	times. Defaults to `429` (Too Many Requests). Can be overridden by
@@ -401,13 +401,13 @@ overloaded. Configuring additional status codes (for example,
 `429,502,503,504`) is intended only as a temporary workaround while the
 underlying provider or proxy infrastructure is fixed.
 
-http.noEPSV::
+`http.noEPSV`::
 	A boolean which disables using of EPSV ftp command by curl.
 	This can be helpful with some "poor" ftp servers which don't
 	support EPSV mode. Can be overridden by the `GIT_CURL_FTP_NO_EPSV`
 	environment variable. Default is false (curl will use EPSV).
 
-http.userAgent::
+`http.userAgent`::
 	The HTTP USER_AGENT string presented to an HTTP server.  The default
 	value represents the version of the Git client such as git/1.7.1.
 	This option allows you to override this value to a more common value
@@ -416,7 +416,7 @@ http.userAgent::
 	of common USER_AGENT strings (but not including those like git/1.7.1).
 	Can be overridden by the `GIT_HTTP_USER_AGENT` environment variable.
 
-http.followRedirects::
+`http.followRedirects`::
 	Whether git should follow HTTP redirects. If set to `true`, git
 	will transparently follow any redirect issued by a server it
 	encounters. If set to `false`, git will treat all redirects as
@@ -426,7 +426,7 @@ http.followRedirects::
 	the base for the follow-up requests, this is generally
 	sufficient. The default is `initial`.
 
-http.<url>.*::
+`http.<url>.*`::
 	Any of the http.* options above can be applied selectively to some URLs.
 	For a config key to match a URL, each element of the config key is
 	compared to that of the URL, in the following order:

base-commit: dec13ab65fd1479d0d70a320aeac692fd289dcf2
-- 
gitgitgadget
