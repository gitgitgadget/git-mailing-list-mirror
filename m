Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844338;
	b=sPnKgsJGksV9L91tw3X/MWQxoEwH7OTn6pOltKVvog/4GidIGBqSHJspluIXtxsQM3+Q
	 BTr1ey+MEgQ+cjxslxxTVYuil7ZOSDTHHU0KrRcZNJoRvSWUyXY6gmxc9bmdmKHLFyRQl
	 KTAqCZu8ulAiO3FoQ4y9MxiEqpEen33CPlSoJGMBwZTxshvRyJMnEXlcl7RWubIWx65bp
	 tKPzYhsWwJSBw+0XaLQzN3o+E+LZ9megdfFKi5pAggnq3qWv5pq3rohTBx3CMeWTt3Olc
	 HVhgaE8uWNqyeqGSWydUNxwX84ZoBBD13Ek45oaFHBcR0Is2k6cjIKrQGpssaoixGAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=U4NZXvSP3zq20Pu18gr18tM8fItyi/pnz0YbBKa/08Q=;
	b=RLTZCBPZCIcwAZwu3rqs/zeByXYP42jMY6QlQHP67QYdDyLbHGgwMWOh1aoKKndoZLXF
	 j3413SZiRPSBl+6qahivVqMe5lUGsi+EdO6Nn7mfX0qh1kPqj2lKpt4Ocop/6rHclTDiv
	 rxYgR/C6NCoklLLAC9JH3+qPO/ngQUkSZ/+G/ODOdAaqOJlxpewHJ6lRygOaBAdeT3MeY
	 +lwvOqEEaVLXvfXIL6vERW9kLWuNH+C2vtEsP7zPLPVfhCZMMZSZxVlEflIxZokrlBnyz
	 XnlQgopfP9963DQO78TWXdhm4Iz2dbbkgVp/JO4ITYE5BX46KSvKDNjktDQsyX3DnFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKJaZqqX;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB29606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 22:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKJaZqqX
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bedac03f13so166910a91.2
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 14:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844337; x=1799449137; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U4NZXvSP3zq20Pu18gr18tM8fItyi/pnz0YbBKa/08Q=;
        b=NKJaZqqXgLbbI8tbXxesst9slY8d/07+yq5tG10CQp72qMqsvMnhRsrSYv17rs6jp7
         AklQK1fFkd8SPUd6UMLTrvgQjZaWc4S4btzDIYMwHVvgDsEMqVMiW5eJi0g3mt8ZLEOs
         CyGN7ytJ9mgwTcmew57+a2m10tHBKqcAoHZPMbMmjeOi2e8xcgfexRgjlxIFGfdBJFGB
         0qXTO/Y3H8jDVUnZkfLePhK+NhSalH1vwJTXfX9TlXhH6+r86y2XeOS2pOQrqDR40Xlr
         Cw57Y3zHuzY2jj+4+jRdFAcmL7YI3EdOhCa4qBh5jZDEcbO/ceBmmBDmQamtW3wMMd3r
         k4DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844337; x=1799449137;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U4NZXvSP3zq20Pu18gr18tM8fItyi/pnz0YbBKa/08Q=;
        b=k/Rt8ivmxofBlzxJTiAoqUqZESYuEKNCkGlQVdif87tDF2NVcge8fcXJaULEDWpbIZ
         Cjm21cOnl+eoq6xSWH9bUfoHKu86I7yf3jKRxF3Sjk/SOQkpIHUDPb+aed4knbwQVqk9
         WWepdlLHOAGDwwkLX7g06oW01wRZtkuRF+n57a0fMVkFXB1I15RX0cuEMi2hdQ1QmUj7
         4IMWkQHovaue7+xKnOX3FSZezFRj+kj1PkuKY05NQQuXNOT4jDKhq5Fe4Ri2NUqGBZmL
         avy7pbxLVgGkcrE1BXNHEm2uy+0/VpJpf6Qvfqi0fipSWb3lrBoeeaNLvQlklOhVQcNv
         H2CA==
X-Forwarded-Encrypted: i=1; AL+hErEiY4ESrKSDSA5kHcbIrwSmQTVYlO11RJdE0LP5361amfkeE7kFrKc2FrKwAvhuq/Rw06s=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3gALNRQEpe34LqTHG/O4LJGh0gJwT4Lo6XxltQC6mtFvEAXfy
	pKd3RgjL9lNd7eTzQ8KuC7dP/VIcw2oLnQwyWpSfNne2tNU3Ni+DiAMl
X-Gm-Gg: AZFdTZepfEjS6XC3E8GhwHLE7zsKj2NwX0rxKjq1AdxHkTJDLAKdeaz8gFIcb2RXK28
	sid/a3PxPyLAU3XYI19sNsY/DNfj6UP0xjHmRlWv+qAjp3AwoYe2NMVDFWUJuczgDVthEkFNdiP
	0ySPf8ADA2gmCh2alhU7f6are3TXImjwtwRML/AO6fuG4dmoGIA0YVs1RlhJ8dzGJVCdi/VzJxT
	EDBdeR3NXO37rxlb/MXhy3lK14aUUSDC0h4z1/Q3jHHVFlE+wgT7i8mVArCFl33lXNV0ZLN2Y1H
	1wDXVUlhcQtvQRAGSMTOGsV/KFNdWQ9U6dhN5dZlm7ZVg7bpOdFDnYxeuGoclHPfB1kScRmyCsp
	j3pHu0YswyLD1KjBEi5Rle6dE2lJDpESMj5NsWQuh9Ivfam7MXvxLN71AM5AsSJ40DO7IFN2ikl
	cUHYb3PMHruELZqhcI17PiO3Xzekq5cBop0kiBmg7MU515CZDZXzVH7Ow6Jek/HSUCIRgja9/iS
	NvQR0eoCV2ACkTI1Tq952o90Ti8YPtSi+klshpOt6MbxEzrOu0DiZQdlCFUn8nwHx/02t1PVeTM
	A9sffuijT7GptMsqhWdWt3mUMQ5r1y3i2thThg5C+51zpA8UzOrVxe7uSaWbt061JmedQoQ9L4l
	yu8jVY1DXbkYxUGYX2kugwri6T+pCIYGgZdvB0hbrN0DVybo=
X-Received: by 2002:a17:90a:ec8d:b0:3bb:f479:e268 with SMTP id 98e67ed59e1d1-3bbf479e58bmr21304369a91.25.1798844336895;
        Fri, 01 Jan 2027 14:58:56 -0800 (PST)
Received: from google.com (233.131.125.34.bc.googleusercontent.com. [34.125.131.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm33579394a91.4.2027.01.01.14.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:58:56 -0800 (PST)
Date: Fri, 1 Jan 2027 23:58:52 +0100
From: Jonathan Nieder <jrnieder@gmail.com>
To: Ian Jackson <ijackson@chiark.greenend.org.uk>
Cc: Nicolas Sigounis <nicolas.sigounis@gmail.com>, git@vger.kernel.org,
	Paul Gevers <elbrus@debian.org>, Jeff King <peff@peff.net>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH 1/3] sigchain: separate ignore stack from handlers
Message-ID: <azgvrMKzi-DcfIT_@google.com>
References: <27294.41562.886194.838010@chiark.greenend.org.uk>
 <CAGaRcztnmmkuZ7_caz98vfGVVVyDUcOsEpELJyqPQu4sBVoeeQ@mail.gmail.com>
 <azfiZKc1uG1DfxMu@google.com>
 <27447.60048.603336.835346@chiark.greenend.org.uk>
 <azguoXE0xfcm2UAs@google.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azguoXE0xfcm2UAs@google.com>

The sigchain model breaks down when keeping SIG_IGN in the same stack as
cleanup handlers.  For example:

 1. A cleanup handler installed via sigchain_push_common() while a
    signal is ignored supersedes SIG_IGN, so the signal runs the cleanup
    handler instead of being ignored (e.g., killing sibling children in
    run_processes_parallel(), as partially worked around in 2226ffaacd
    "run_processes_parallel(): fix order of sigpipe handling",
    2026-04-08).

 2. Cleanup handlers such as cleanup_children_on_signal() in
    run-command.c and remove_tempfiles_on_signal() in tempfile.c are
    lazily registered when first relevant rather than showing up in
    scoped push/pop pairs. If that registration happens inside a scoped
    sigchain_push(SIG_IGN) ... sigchain_pop() block (as in
    builtin/fetch.c, for example), the pop pops the cleanup handler
    instead of SIG_IGN, leaving the signal ignored for the rest of the
    process lifetime.

 3. A cleanup handler that assumes it is preparing for exit becomes
    counter-productive when triggered by an ignored signal, because once
    the handler is popped and we fall back to SIG_IGN handling,
    execution resumes in the cleaned-up state without the cleanup
    handler re-armed.

So instead, treat them as two separate stacks instead. Handle signal
ignoring using a counter managed by sigchain_push_ignore() and
sigchain_pop_ignore() and recording the pre-sigchain disposition per
signal. When any ignore request is active (or if the signal was already
SIG_IGN before sigchain touched it), keep the OS disposition as SIG_IGN
regardless of handler pushes or pops.

Among other benefits, this lets us get rid of the subtle ordering
constraint in run_processes_parallel().

Suggested-by: Jeff King <peff@peff.net>
Signed-off-by: Jonathan Nieder <jrnieder@gmail.com>
---
 add-patch.c                  |  4 +-
 builtin/fetch.c              |  4 +-
 builtin/receive-pack.c       | 12 ++---
 connected.c                  |  4 +-
 convert.c                    | 12 ++---
 credential.c                 |  4 +-
 editor.c                     |  8 ++--
 fetch-pack.c                 |  4 +-
 gpg-interface.c              | 16 +++----
 parallel-checkout.c          |  4 +-
 run-command.c                |  8 +---
 sigchain.c                   | 88 ++++++++++++++++++++++++++++++++----
 sigchain.h                   | 16 ++++++-
 sub-process.c                |  8 ++--
 t/helper/test-proc-receive.c |  4 +-
 t/helper/test-sigchain.c     | 50 +++++++++++++++++---
 t/t0005-signals.sh           | 26 +++++++++++
 trace2/tr2_dst.c             |  4 +-
 transport-helper.c           |  8 ++--
 upload-pack.c                |  6 +--
 20 files changed, 217 insertions(+), 73 deletions(-)

diff --git a/add-patch.c b/add-patch.c
index ad581eb4aea..48590d0aabf 100644
--- a/add-patch.c
+++ b/add-patch.c
@@ -1680,13 +1680,13 @@ static size_t patch_update_file(struct add_p_state *s,
 			if (rendered_hunk_index != hunk_index) {
 				if (use_pager) {
 					setup_pager(s->r);
-					sigchain_push(SIGPIPE, SIG_IGN);
+					sigchain_push_ignore(SIGPIPE);
 				}
 				render_hunk(s, hunk, 0, colored, &s->buf);
 				fputs(s->buf.buf, stdout);
 				rendered_hunk_index = hunk_index;
 				if (use_pager) {
-					sigchain_pop(SIGPIPE);
+					sigchain_pop_ignore(SIGPIPE);
 					wait_for_pager();
 					use_pager = 0;
 				}
diff --git a/builtin/fetch.c b/builtin/fetch.c
index c646bc6698d..8527b01fdac 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -2550,10 +2550,10 @@ static int fetch_one(struct remote *remote, int argc, const char **argv,
 
 	sigchain_push_common(unlock_pack_on_signal);
 	atexit(unlock_pack_atexit);
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 	exit_code = do_fetch(gtransport, &rs, config, filter_options,
 			     updated_tips);
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 	refspec_clear(&rs);
 	transport_disconnect(gtransport);
 	gtransport = NULL;
diff --git a/builtin/receive-pack.c b/builtin/receive-pack.c
index 4f8f58950a9..deaa1686bbb 100644
--- a/builtin/receive-pack.c
+++ b/builtin/receive-pack.c
@@ -1012,10 +1012,10 @@ static int run_receive_report_hook(struct strbuf *report)
 	prepare_sideband_async(&sideband_async, &saved_stderr,
 			       &sideband_async_started);
 
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 	ret = pipe_command(&proc, report->buf, report->len, &out,
 			   report->len, NULL, 0);
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	finish_sideband_async(&sideband_async, saved_stderr,
 			      sideband_async_started);
@@ -1212,7 +1212,7 @@ static int run_proc_receive_hook(struct command *commands,
 		return code;
 	}
 
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 
 	/* Version negotiaton */
 	packet_reader_init(&reader, proc.out, NULL, 0,
@@ -1327,7 +1327,7 @@ static int run_proc_receive_hook(struct command *commands,
 		rp_error("%s", errmsg.buf);
 		strbuf_release(&errmsg);
 	}
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	return code;
 }
@@ -2645,7 +2645,7 @@ int cmd_receive_pack(int argc,
 		execute_commands(commands, !!unpack_status.len, &si, transaction,
 				 &push_options);
 		odb_transaction_finalize(transaction);
-		sigchain_push(SIGPIPE, SIG_IGN);
+		sigchain_push_ignore(SIGPIPE);
 
 		switch (version) {
 		case REPORT_STATUS_V2:
@@ -2656,7 +2656,7 @@ int cmd_receive_pack(int argc,
 			break;
 		}
 
-		sigchain_pop(SIGPIPE);
+		sigchain_pop_ignore(SIGPIPE);
 		run_receive_hook(commands, "post-receive", 1, NULL,
 				 &push_options);
 		run_update_post_hook(commands);
diff --git a/connected.c b/connected.c
index bfb771e4695..58c908c801b 100644
--- a/connected.c
+++ b/connected.c
@@ -194,7 +194,7 @@ int check_connected(struct repository *repo,
 	if (start_command(&rev_list))
 		return error(_("Could not run 'git rev-list'"));
 
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 
 	rev_list_in = xfdopen(rev_list.in, "w");
 
@@ -237,7 +237,7 @@ int check_connected(struct repository *repo,
 	if (fclose(rev_list_in))
 		err = error_errno(_("failed to close rev-list's stdin"));
 
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 	if (new_pack) {
 		close_pack(new_pack);
 		free(new_pack);
diff --git a/convert.c b/convert.c
index 036506842c3..52c75b8071a 100644
--- a/convert.c
+++ b/convert.c
@@ -668,7 +668,7 @@ static int filter_buffer_or_fd(int in UNUSED, int out, void *data)
 			     params->cmd);
 	}
 
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 
 	if (params->src) {
 		write_err = (write_in_full(child_process.in,
@@ -687,7 +687,7 @@ static int filter_buffer_or_fd(int in UNUSED, int out, void *data)
 		error(_("cannot feed the input to external filter '%s'"),
 		      params->cmd);
 
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	status = finish_command(&child_process);
 	if (status)
@@ -838,7 +838,7 @@ static int apply_multi_file_filter(const char *path, const char *src, size_t len
 	else
 		die(_("unexpected filter type"));
 
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 
 	assert(strlen(filter_type) < LARGE_PACKET_DATA_MAX - strlen("command=\n"));
 	err = packet_write_fmt_gently(process->in, "command=%s\n", filter_type);
@@ -922,7 +922,7 @@ static int apply_multi_file_filter(const char *path, const char *src, size_t len
 	}
 
 done:
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	if (err)
 		handle_filter_error(&filter_status, entry, wanted_capability);
@@ -950,7 +950,7 @@ int async_query_available_blobs(const char *cmd, struct string_list *available_p
 		return 0;
 	}
 	process = &entry->subprocess.process;
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 
 	err = packet_write_fmt_gently(
 		process->in, "command=list_available_blobs\n");
@@ -976,7 +976,7 @@ int async_query_available_blobs(const char *cmd, struct string_list *available_p
 	err = strcmp(filter_status.buf, "success");
 
 done:
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	if (err)
 		handle_filter_error(&filter_status, entry, 0);
diff --git a/credential.c b/credential.c
index 2594c0c4229..5b9f1b47c3c 100644
--- a/credential.c
+++ b/credential.c
@@ -460,10 +460,10 @@ static int run_credential_helper(struct credential *c,
 		return -1;
 
 	fp = xfdopen(helper.in, "w");
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 	credential_write(c, fp, want_output ? CREDENTIAL_OP_HELPER : CREDENTIAL_OP_RESPONSE);
 	fclose(fp);
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	if (want_output) {
 		int r;
diff --git a/editor.c b/editor.c
index 0d1cb8768db..3e4c8b5c861 100644
--- a/editor.c
+++ b/editor.c
@@ -97,13 +97,13 @@ static int launch_specified_editor(const char *editor, const char *path,
 			return error("unable to start editor '%s'", editor);
 		}
 
-		sigchain_push(SIGINT, SIG_IGN);
-		sigchain_push(SIGQUIT, SIG_IGN);
+		sigchain_push_ignore(SIGINT);
+		sigchain_push_ignore(SIGQUIT);
 		ret = finish_command(&p);
 		strbuf_release(&realpath);
 		sig = ret - 128;
-		sigchain_pop(SIGINT);
-		sigchain_pop(SIGQUIT);
+		sigchain_pop_ignore(SIGINT);
+		sigchain_pop_ignore(SIGQUIT);
 		if (sig == SIGINT || sig == SIGQUIT)
 			raise(sig);
 		if (print_waiting_for_editor && !is_terminal_dumb())
diff --git a/fetch-pack.c b/fetch-pack.c
index 55d311c0c32..ec24df40b35 100644
--- a/fetch-pack.c
+++ b/fetch-pack.c
@@ -1067,7 +1067,7 @@ static int get_pack(struct fetch_pack_args *args,
 	if (index_pack_args)
 		strvec_pushv(index_pack_args, cmd.args.v);
 
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 
 	cmd.in = demux.out;
 	cmd.git_cmd = 1;
@@ -1103,7 +1103,7 @@ static int get_pack(struct fetch_pack_args *args,
 	if (use_sideband && finish_async(&demux))
 		die(_("error in sideband demultiplexer"));
 
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	/*
 	 * Now that index-pack has succeeded, write the promisor file using the
diff --git a/gpg-interface.c b/gpg-interface.c
index 60c315fba97..8b3967e9c70 100644
--- a/gpg-interface.c
+++ b/gpg-interface.c
@@ -375,10 +375,10 @@ static int verify_gpg_signed_buffer(struct signature_check *sigc,
 		     "--verify", temp->filename.buf, "-",
 		     NULL);
 
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 	ret = pipe_command(&gpg, sigc->payload, sigc->payload_len, &gpg_stdout, 0,
 			   &gpg_stderr, 0);
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	delete_tempfile(&temp);
 
@@ -586,10 +586,10 @@ static int verify_ssh_signed_buffer(struct signature_check *sigc,
 				}
 			}
 
-			sigchain_push(SIGPIPE, SIG_IGN);
+			sigchain_push_ignore(SIGPIPE);
 			ret = pipe_command(&ssh_keygen, sigc->payload, sigc->payload_len,
 					   &ssh_keygen_out, 0, &ssh_keygen_err, 0);
-			sigchain_pop(SIGPIPE);
+			sigchain_pop_ignore(SIGPIPE);
 
 			FREE_AND_NULL(principal);
 
@@ -1026,10 +1026,10 @@ static int sign_buffer_gpg(struct strbuf *buffer, struct strbuf *signature,
 	 * When the username signingkey is bad, program could be terminated
 	 * because gpg exits without reading and then write gets SIGPIPE.
 	 */
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 	ret = pipe_command(&gpg, buffer->buf, buffer->len,
 			   signature, 1024, &gpg_status, 0);
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	for (cp = gpg_status.buf;
 	     cp && (cp = strstr(cp, "[GNUPG:] SIG_CREATED "));
@@ -1111,9 +1111,9 @@ static int sign_buffer_ssh(struct strbuf *buffer, struct strbuf *signature,
 		strvec_push(&signer.args, "-U");
 	strvec_push(&signer.args, buffer_file->filename.buf);
 
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 	ret = pipe_command(&signer, NULL, 0, NULL, 0, &signer_stderr, 0);
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	if (ret) {
 		if (strstr(signer_stderr.buf, "usage:"))
diff --git a/parallel-checkout.c b/parallel-checkout.c
index a0dddfd0bfd..6d52af1f521 100644
--- a/parallel-checkout.c
+++ b/parallel-checkout.c
@@ -450,11 +450,11 @@ static void send_one_item(int fd, struct parallel_checkout_item *pc_item)
 static void send_batch(int fd, size_t start, size_t nr)
 {
 	size_t i;
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 	for (i = 0; i < nr; i++)
 		send_one_item(fd, &parallel_checkout.items[start + i]);
 	packet_flush(fd);
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 }
 
 static struct pc_worker *setup_workers(struct checkout *state, int num_workers)
diff --git a/run-command.c b/run-command.c
index ce84db87824..2e86abf766e 100644
--- a/run-command.c
+++ b/run-command.c
@@ -1913,12 +1913,8 @@ void run_processes_parallel(const struct run_process_parallel_opts *opts)
 	 * Child tasks might receive input via stdin, terminating early (or not), so
 	 * ignore the default SIGPIPE which gets handled by each feed_pipe_fn which
 	 * actually writes the data to children stdin fds.
-	 *
-	 * This _must_ come after pp_init(), because it installs its own
-	 * SIGPIPE handler (to cleanup children), and we want to supersede
-	 * that.
 	 */
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 
 	while (1) {
 		for (i = 0;
@@ -1945,7 +1941,7 @@ void run_processes_parallel(const struct run_process_parallel_opts *opts)
 		}
 	}
 
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	pp_cleanup(&pp, opts);
 
diff --git a/sigchain.c b/sigchain.c
index 66123bdbabb..cb55e8de3d1 100644
--- a/sigchain.c
+++ b/sigchain.c
@@ -4,9 +4,11 @@
 #define SIGCHAIN_MAX_SIGNALS 32
 
 struct sigchain_signal {
-	sigchain_fun *old;
+	sigchain_fun *handlers;
 	int n;
 	int alloc;
+	int ignore_count;
+	sigchain_fun orig;
 };
 static struct sigchain_signal signals[SIGCHAIN_MAX_SIGNALS];
 
@@ -16,16 +18,47 @@ static void check_signum(int sig)
 		BUG("signal out of range: %d", sig);
 }
 
+/*
+ * Record the existing signal disposition before overriding it. If the
+ * signal was ignored, we must keep it ignored (see sigchain.h for
+ * details).
+ */
+static int sigchain_first(int sig, sigchain_fun f)
+{
+	struct sigchain_signal *s = signals + sig;
+	sigchain_fun old;
+	check_signum(sig);
+
+	old = signal(sig, f);
+	if (old == SIG_ERR)
+		return -1;
+	if (f != SIG_IGN && old == SIG_IGN &&
+			signal(sig, SIG_IGN) == SIG_ERR)
+		return -1;
+
+	s->orig = old;
+	return 0;
+}
+
 int sigchain_push(int sig, sigchain_fun f)
 {
 	struct sigchain_signal *s = signals + sig;
 	check_signum(sig);
+	if (f == SIG_IGN)
+		BUG("use sigchain_push_ignore() to ignore signals");
 
-	ALLOC_GROW(s->old, s->n + 1, s->alloc);
-	s->old[s->n] = signal(sig, f);
-	if (s->old[s->n] == SIG_ERR)
-		return -1;
-	s->n++;
+	if (!s->n && !s->ignore_count) {
+		if (sigchain_first(sig, f))
+			return -1;
+	} else if (s->ignore_count || s->orig == SIG_IGN) {
+		/* Keep the signal ignored. */
+	} else {
+		if (signal(sig, f) == SIG_ERR)
+			return -1;
+	}
+
+	ALLOC_GROW(s->handlers, s->n + 1, s->alloc);
+	s->handlers[s->n++] = f;
 	return 0;
 }
 
@@ -36,12 +69,51 @@ int sigchain_pop(int sig)
 	if (s->n < 1)
 		return 0;
 
-	if (signal(sig, s->old[s->n - 1]) == SIG_ERR)
-		return -1;
+	if (!s->ignore_count && s->orig != SIG_IGN) {
+		sigchain_fun next = s->n > 1 ? s->handlers[s->n - 2] : s->orig;
+		if (signal(sig, next) == SIG_ERR)
+			return -1;
+	}
 	s->n--;
 	return 0;
 }
 
+int sigchain_push_ignore(int sig)
+{
+	struct sigchain_signal *s = signals + sig;
+	check_signum(sig);
+
+	if (!s->n && !s->ignore_count) {
+		if (sigchain_first(sig, SIG_IGN))
+			return -1;
+	} else if (s->ignore_count || s->orig == SIG_IGN) {
+		/* Keep the signal ignored. */
+	} else {
+		if (signal(sig, SIG_IGN) == SIG_ERR)
+			return -1;
+	}
+	s->ignore_count++;
+	return 0;
+}
+
+int sigchain_pop_ignore(int sig)
+{
+	struct sigchain_signal *s = signals + sig;
+	check_signum(sig);
+	if (s->ignore_count < 1)
+		BUG("sigchain_pop_ignore(%d) without matching push", sig);
+
+	if (s->ignore_count > 1 || s->orig == SIG_IGN) {
+		/* Keep the signal ignored. */
+	} else {
+		sigchain_fun next = s->n > 0 ? s->handlers[s->n - 1] : s->orig;
+		if (signal(sig, next) == SIG_ERR)
+			return -1;
+	}
+	s->ignore_count--;
+	return 0;
+}
+
 void sigchain_push_common(sigchain_fun f)
 {
 	sigchain_push(SIGINT, f);
diff --git a/sigchain.h b/sigchain.h
index 8e6bada8928..b4e362defda 100644
--- a/sigchain.h
+++ b/sigchain.h
@@ -33,12 +33,15 @@
  *   }
  * ------------------------------------------
  *
+ * sigchain_push() does not accept SIG_IGN. You can use the helpers
+ * sigchain_push_ignore() and sigchain_pop_ignore() so ignoring a signal
+ * skips its handler chain, too. Because an ignored signal does not exit
+ * the program, it does not cleanup handlers to clean up.
  */
 
 /**
  * Handlers are given the typedef of sigchain_fun. This is the same type
- * that is given to signal() or sigaction(). It is perfectly reasonable to
- * push SIG_DFL or SIG_IGN onto the stack.
+ * that is given to signal() or sigaction().
  */
 typedef void (*sigchain_fun)(int);
 
@@ -46,6 +49,15 @@ typedef void (*sigchain_fun)(int);
 int sigchain_push(int sig, sigchain_fun f);
 int sigchain_pop(int sig);
 
+/**
+ * Push or pop an ignore request for an individual signal. While one or
+ * more ignore requests are active (or if the signal was already SIG_IGN
+ * before sigchain touched it), the signal remains ignored even if
+ * cleanup handlers are pushed onto or popped from the stack.
+ */
+int sigchain_push_ignore(int sig);
+int sigchain_pop_ignore(int sig);
+
 /**
  * push the handler onto the stack for the common signals:
  * SIGINT, SIGHUP, SIGTERM, SIGQUIT and SIGPIPE.
diff --git a/sub-process.c b/sub-process.c
index 2d5c9651697..ce061c77321 100644
--- a/sub-process.c
+++ b/sub-process.c
@@ -63,11 +63,11 @@ void subprocess_stop(struct hashmap *hashmap, struct subprocess_entry *entry)
 
 static void subprocess_exit_handler(struct child_process *process)
 {
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 	/* Closing the pipe signals the subprocess to initiate a shutdown. */
 	close(process->in);
 	close(process->out);
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 	/* Finish command will wait until the shutdown is complete. */
 	finish_command(process);
 }
@@ -216,13 +216,13 @@ int subprocess_handshake(struct subprocess_entry *entry,
 	int retval;
 	struct child_process *process = &entry->process;
 
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 
 	retval = handshake_version(process, welcome_prefix, versions,
 				   chosen_version) ||
 		 handshake_capabilities(process, capabilities,
 					supported_capabilities);
 
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 	return retval;
 }
diff --git a/t/helper/test-proc-receive.c b/t/helper/test-proc-receive.c
index 8eccc34216c..e7554588d9a 100644
--- a/t/helper/test-proc-receive.c
+++ b/t/helper/test-proc-receive.c
@@ -160,7 +160,7 @@ int cmd__proc_receive(int argc, const char **argv)
 			   PACKET_READ_CHOMP_NEWLINE |
 			   PACKET_READ_GENTLE_ON_EOF);
 
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 	proc_receive_verison(&reader);
 	proc_receive_read_commands(&reader, &commands);
 	proc_receive_read_push_options(&reader, &push_options);
@@ -194,7 +194,7 @@ int cmd__proc_receive(int argc, const char **argv)
 		for_each_string_list_item(item, &returns)
 			packet_write_fmt(1, "%s\n", item->string);
 	packet_flush(1);
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	while (commands) {
 		struct command *next = commands->next;
diff --git a/t/helper/test-sigchain.c b/t/helper/test-sigchain.c
index 2d5ecf73831..1b3d7397db3 100644
--- a/t/helper/test-sigchain.c
+++ b/t/helper/test-sigchain.c
@@ -13,11 +13,49 @@ X(two)
 X(three)
 #undef X
 
-int cmd__sigchain(int argc UNUSED, const char **argv UNUSED)
+int cmd__sigchain(int argc, const char **argv)
 {
-	sigchain_push(SIGTERM, one);
-	sigchain_push(SIGTERM, two);
-	sigchain_push(SIGTERM, three);
-	raise(SIGTERM);
-	return 0;
+	if (argc < 2) {
+		sigchain_push(SIGTERM, one);
+		sigchain_push(SIGTERM, two);
+		sigchain_push(SIGTERM, three);
+		raise(SIGTERM);
+		return 0;
+	}
+
+	if (!strcmp(argv[1], "ignore-handler")) {
+		sigchain_push_ignore(SIGTERM);
+		sigchain_push(SIGTERM, one);
+		raise(SIGTERM);
+		puts("ignored");
+		fflush(stdout);
+		sigchain_pop_ignore(SIGTERM);
+		raise(SIGTERM);
+		return 0;
+	}
+
+	if (!strcmp(argv[1], "nested-ignore")) {
+		sigchain_push(SIGTERM, one);
+		sigchain_push_ignore(SIGTERM);
+		sigchain_push_ignore(SIGTERM);
+		raise(SIGTERM);
+		sigchain_pop_ignore(SIGTERM);
+		raise(SIGTERM);
+		puts("still-ignored");
+		fflush(stdout);
+		sigchain_pop_ignore(SIGTERM);
+		raise(SIGTERM);
+		return 0;
+	}
+
+	if (!strcmp(argv[1], "orig-ignore")) {
+		sigchain_push(SIGTERM, one);
+		raise(SIGTERM);
+		puts("survived");
+		fflush(stdout);
+		sigchain_pop(SIGTERM);
+		return 0;
+	}
+
+	die("unknown mode: %s", argv[1]);
 }
diff --git a/t/t0005-signals.sh b/t/t0005-signals.sh
index 84319cf169e..b32f85f7076 100755
--- a/t/t0005-signals.sh
+++ b/t/t0005-signals.sh
@@ -51,4 +51,30 @@ test_expect_success !MINGW 'a constipated git dies with SIGPIPE even if parent i
 	test_match_signal 13 "$OUT"
 '
 
+test_expect_success !MINGW 'sigchain ignore supersedes later handlers until popped' '
+	cat >expect <<-\EOF &&
+	ignored
+	one
+	EOF
+	{ test-tool sigchain ignore-handler >actual; ret=$?; } &&
+	test_match_signal 15 "$ret" &&
+	test_cmp expect actual
+'
+
+test_expect_success !MINGW 'sigchain nested ignore is reference-counted' '
+	cat >expect <<-\EOF &&
+	still-ignored
+	one
+	EOF
+	{ test-tool sigchain nested-ignore >actual; ret=$?; } &&
+	test_match_signal 15 "$ret" &&
+	test_cmp expect actual
+'
+
+test_expect_success !MINGW 'sigchain preserves externally ignored signal' '
+	echo survived >expect &&
+	(trap "" TERM && test-tool sigchain orig-ignore >actual) &&
+	test_cmp expect actual
+'
+
 test_done
diff --git a/trace2/tr2_dst.c b/trace2/tr2_dst.c
index 5be892cd5cd..ced41e95340 100644
--- a/trace2/tr2_dst.c
+++ b/trace2/tr2_dst.c
@@ -382,9 +382,9 @@ void tr2_dst_write_line(struct tr2_dst *dst, struct strbuf *buf_line)
 	 *
 	 * If we get an IO error, just close the trace dst.
 	 */
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 	bytes = write(fd, buf_line->buf, buf_line->len);
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 	if (bytes >= 0)
 		return;
 
diff --git a/transport-helper.c b/transport-helper.c
index 597be7dae89..bb990ec5081 100644
--- a/transport-helper.c
+++ b/transport-helper.c
@@ -175,10 +175,10 @@ static struct child_process *get_helper(struct transport *transport)
 		die_errno(_("can't dup helper output fd"));
 	data->out = xfdopen(duped, "r");
 
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 	if (write_constant_gently(helper->in, "capabilities\n") < 0)
 		die("remote helper '%s' aborted session", data->name);
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	while (1) {
 		const char *capname, *arg;
@@ -258,9 +258,9 @@ static int disconnect_helper(struct transport *transport)
 			 * most likely error is EPIPE due to the helper dying
 			 * to report an error itself.
 			 */
-			sigchain_push(SIGPIPE, SIG_IGN);
+			sigchain_push_ignore(SIGPIPE);
 			xwrite(data->helper->in, "\n", 1);
-			sigchain_pop(SIGPIPE);
+			sigchain_pop_ignore(SIGPIPE);
 		}
 		close(data->helper->in);
 		close(data->helper->out);
diff --git a/upload-pack.c b/upload-pack.c
index 11a8073f116..7c92de2bb4d 100644
--- a/upload-pack.c
+++ b/upload-pack.c
@@ -671,7 +671,7 @@ static int do_reachable_revlist(struct child_process *cmd,
 	 * it terminates, which will cause SIGPIPE in the write loop
 	 * below.
 	 */
-	sigchain_push(SIGPIPE, SIG_IGN);
+	sigchain_push_ignore(SIGPIPE);
 
 	if (start_command(cmd))
 		goto error;
@@ -705,12 +705,12 @@ static int do_reachable_revlist(struct child_process *cmd,
 		goto error;
 	fclose(cmd_in);
 	cmd->in = -1;
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	return 0;
 
 error:
-	sigchain_pop(SIGPIPE);
+	sigchain_pop_ignore(SIGPIPE);
 
 	if (cmd_in)
 		fclose(cmd_in);
-- 
2.98.0.rc2.309.g53c45e8dc2

