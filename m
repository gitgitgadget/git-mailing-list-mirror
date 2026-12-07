Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669913;
	b=W4fQUguuj7uaX7DwM1sRxxgEiBnkAEMHVWV7pXv2JiBr83vWK/YO5NC2dr10ZVpddu41
	 IsyOz0m86iDO7I6jcPqbrfGyY8Vp9nTScwK7qYquTACmeJpV2CaXTag5d/oNmvrWS0Z+Z
	 jb0T3RtW6XsebreXvnbRQNMW/3b9F40wdJCUNX6B4xxB04O9I7VeInbDgHFzRk5KesGyo
	 ooEMoQFoiGBBzrjAd0wg1vTbAaHVVN/k98xFLdjpNI6WLC5uHCg0Q9Tca+iKGJA4pMkwK
	 PInfm0d4SvPD/d4kxGBlVM2L9yu+OjTMGez3fMoY+qq5p5Z+CJYwxBFOQ9ZjzLDAWyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669913;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DTpKtebfBRvcKy3oem0lW7vPGqfzopBAB4zVJwqF1Tk=;
	b=xaEofIdK2ipb/B3kUYqq6aHpyXznifBhrMvW50AZRyvfLHj4wFrxYW1P9Vm7hIiocTdp
	 gq70Bga3fGZkncykP8badLAF+Xh2EJu4H+ENAY1uw/xKDpjT9mNQfCUz5SoNTCBXKgkyw
	 7CGqPOdU0LC/51KBgzCAnnZrsD4QkQ50PO35OiYZ+g5lOK46QM8DZ+dspR6uP31NCJ5OY
	 O26w2KBKvtRpV3TwCVAPMpDEFwEVUeqQLpBoSZpOptKHoOK0ejyLt4Gn0V43zrEP8Qsud
	 xPAvhYRhwbvaV2FGWAL61T+AxMT8MpvqVUZ7C/BicV4xTQiiHsL0SLOLyiBrEeHNLew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=BU6IE7Eb;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2563E606A32D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 18:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2563E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=BU6IE7Eb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796669910; x=1796929110;
	bh=DTpKtebfBRvcKy3oem0lW7vPGqfzopBAB4zVJwqF1Tk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=BU6IE7EbKvmfy1wUyocNvdD0A7htGieReaGNJba37BbsublnnnXR4lo/zHxzL5Fx7
	 qWZyfOvlaRorwyrAd/moTYEpis0PcYBQwJY8vroz5jrfdeFmFPd+C19d8+e0a0OSXI
	 OgpzQtVxnxU7Q8Qf0BibxR98rgp1jwgZCzLTPH+WEIa63vfMtgGxbllOqwOs6LrlZa
	 dccHS9gH+a4Z+sR3nCKUWoNsywLc0HxBzIsa1Y1+ipXrIfffxi1TlzkQ1gwLk5bLoG
	 6OJDAYFhw7DkCzPkPxPhYTkzmYiQ2+k6ihMGbrrxwsZThyrQdbiGQAD9bHzTP9z1N7
	 FqOMy5W5xoQ+g==
Date: Mon, 07 Dec 2026 18:58:23 +0000
To: "git@vger.kernel.org" <git@vger.kernel.org>
From: ocampeau <ocampeau@proton.me>
Cc: Olivier Campeau <ocampeau@proton.me>
Subject: [PATCH] receive-pack: run receive-report hook without a requested report
Message-ID: <20261207185818.55404-1-ocampeau@proton.me>
Feedback-ID: 137532455:user:proton
X-Pm-Message-ID: d07812784f588ef3a9649c519caf738f23de1daa
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

git-receive-pack(1) runs the `receive-report` hook only when the
client requests a status report. The hook runs after reference
updates have been applied, so it can observe the push outcome and
adjust the report before it is sent to the client. When the client
doesn't request a report, however, the hook is skipped and cannot
observe that push. This is problematic for hooks that need to act
on every push regardless of whether the client is interested in its
result.

Always run the hook after reference updates, regardless of whether the
client requested a status report. If no report was requested, the output
is discarded.

Signed-off-by: Olivier Campeau <ocampeau@proton.me>
---
 builtin/receive-pack.c         | 40 +++++++++++-----------
 t/t5412-receive-report-hook.sh | 62 ++++++++++++++++++++++++++++++++++
 2 files changed, 81 insertions(+), 21 deletions(-)

diff --git a/builtin/receive-pack.c b/builtin/receive-pack.c
index 4f8f58950a..176fc273eb 100644
--- a/builtin/receive-pack.c
+++ b/builtin/receive-pack.c
@@ -2507,26 +2507,6 @@ static void generate_report(struct strbuf *buf, stru=
ct command *commands,
 =09packet_buf_flush(buf);
 }
=20
-static void report(struct command *commands, const struct strbuf *unpack_s=
tatus,
-=09=09   enum report_status_version version)
-{
-=09struct strbuf buf =3D STRBUF_INIT;
-
-=09generate_report(&buf, commands, unpack_status, version);
-
-=09if (run_receive_report_hook(&buf)) {
-=09=09strbuf_reset(&buf);
-=09=09override_cmds_error(commands, "receive-report hook failed");
-=09=09generate_report(&buf, commands, unpack_status, version);
-=09}
-
-=09if (use_sideband)
-=09=09send_sideband(1, 1, buf.buf, buf.len, use_sideband);
-=09else
-=09=09write_or_die(1, buf.buf, buf.len);
-=09strbuf_release(&buf);
-}
-
 static int delete_only(struct command *commands)
 {
 =09struct command *cmd;
@@ -2616,6 +2596,7 @@ int cmd_receive_pack(int argc,
 =09if ((commands =3D read_head_info(&reader, &shallow, &version))) {
 =09=09struct string_list push_options =3D STRING_LIST_INIT_DUP;
 =09=09struct strbuf unpack_status =3D STRBUF_INIT;
+=09=09struct strbuf report =3D STRBUF_INIT;
=20
 =09=09if (use_push_options)
 =09=09=09read_push_options(&reader, &push_options);
@@ -2647,15 +2628,32 @@ int cmd_receive_pack(int argc,
 =09=09odb_transaction_finalize(transaction);
 =09=09sigchain_push(SIGPIPE, SIG_IGN);
=20
+=09=09/*
+=09=09 * Run the receive-report hook even when the client did not
+=09=09 * request a report, so that the hook always learns the outcome
+=09=09 * of the push.
+=09=09 */
+=09=09generate_report(&report, commands, &unpack_status, version);
+=09=09if (run_receive_report_hook(&report)) {
+=09=09=09strbuf_reset(&report);
+=09=09=09override_cmds_error(commands, "receive-report hook failed");
+=09=09=09generate_report(&report, commands, &unpack_status, version);
+=09=09}
+
 =09=09switch (version) {
 =09=09case REPORT_STATUS_V2:
 =09=09case REPORT_STATUS_V0:
-=09=09=09report(commands, &unpack_status, version);
+=09=09=09if (use_sideband)
+=09=09=09=09send_sideband(1, 1, report.buf, report.len,
+=09=09=09=09=09      use_sideband);
+=09=09=09else
+=09=09=09=09write_or_die(1, report.buf, report.len);
 =09=09=09break;
 =09=09case REPORT_STATUS_UNKNOWN:
 =09=09=09break;
 =09=09}
=20
+=09=09strbuf_release(&report);
 =09=09sigchain_pop(SIGPIPE);
 =09=09run_receive_hook(commands, "post-receive", 1, NULL,
 =09=09=09=09 &push_options);
diff --git a/t/t5412-receive-report-hook.sh b/t/t5412-receive-report-hook.s=
h
index 2f6515b5f0..5c6f8bc9bf 100755
--- a/t/t5412-receive-report-hook.sh
+++ b/t/t5412-receive-report-hook.sh
@@ -254,4 +254,66 @@ test_expect_success "hook stderr is relayed to client =
via sideband" '
 =09test_grep "remote: hook-stderr-message" out
 '
=20
+# Send a push that updates main from A to B to receive-pack, with the
+# object-format capability only, without requesting a status report.
+push_without_report () {
+=09caps=3D"object-format=3D$(test_oid algo)" &&
+=09{
+=09=09printf "%s %s refs/heads/main\0%s\n" $A $B "$caps" | packetize_raw &=
&
+=09=09printf 0000 &&
+=09=09printf "^%s\n%s\n" $A $B |
+=09=09git -C workbench pack-objects --stdout --revs --thin
+=09} | git receive-pack --stateless-rpc upstream
+}
+
+test_expect_success "hook runs without a requested report" '
+=09test_when_finished "rm -rf upstream" &&
+=09test_when_finished "git -C workbench remote remove origin" &&
+
+=09git init --bare upstream &&
+=09git -C workbench remote add origin ../upstream &&
+=09git -C workbench push origin $A:refs/heads/main &&
+
+=09test_hook -C upstream --setup receive-report <<-\EOF &&
+=09tee raw
+=09EOF
+
+=09push_without_report >out &&
+=09test_must_be_empty out &&
+
+=09test-tool pkt-line unpack <upstream/raw >actual-report &&
+=09cat >expect-report <<-\EOF &&
+=09unpack ok
+=09ok refs/heads/main
+=090000
+=09EOF
+=09test_cmp expect-report actual-report &&
+
+=09echo $B >expect &&
+=09git -C upstream rev-parse refs/heads/main >actual &&
+=09test_cmp expect actual
+'
+
+test_expect_success "hook failure without a requested report skips post-re=
ceive" '
+=09test_when_finished "rm -rf upstream" &&
+=09test_when_finished "git -C workbench remote remove origin" &&
+
+=09git init --bare upstream &&
+=09git -C workbench remote add origin ../upstream &&
+=09git -C workbench push origin $A:refs/heads/main &&
+
+=09test_hook -C upstream --setup receive-report <<-\EOF &&
+=09exit 1
+=09EOF
+=09test_hook -C upstream --setup post-receive <<-\EOF &&
+=09cat >post-receive.in
+=09EOF
+
+=09push_without_report >out &&
+=09test_must_be_empty out &&
+
+=09# Every update is rejected, so post-receive does not run.
+=09test_path_is_missing upstream/post-receive.in
+'
+
 test_done
--=20
2.54.0.451.g71bed573a0


