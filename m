Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826434;
	b=otdMy6zw7BhACkImcTUIiSJhhhruvq4Z7lGFukS/JMj6ugq2QQaw4SoAEZj1dP5PoZA0
	 s9E/bP64N1M1wR1ga70NCRPCG5iJfNMoCFFsMGGyibUTVLfx6/8NYYB4JcVZWQZpLNqpB
	 WYgEb+iNP8nTP63Zgg1N6hr7kFBtyebAvTH0RBV9hvQeznYX9i7sE06lZSuarnJKwtA43
	 YsjJyp2ktWm7Ro/0HTx90ZqxI7TETJE+/fX4rM1qxjtwK8Phwq5owaVOBTZUt2XFZ69Lo
	 je5x9P3UJmBlt3JHTI+S9gAvwJhhCjthKjGfIc/3ZkY9wyPELfOhd7yVFkAnLQTnMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826434;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qAQkCp+T8fZW4zJ5U/upV0B+jVLvgrRG+9ONvC5q/Vs=;
	b=OiODiglmXLkyR2QrTc/CwfRqv3UAvHuIM7XCE9UNgJrh8Sd6reqFiZBH5sxPtzeVBMRp
	 taZCwtHyS8N4VHWM7x8xGbHsPOXGXPstTY+i4nklXq3vFZPYZwfVpRPQkHeMlxq8u/6P2
	 c3Ok3yEN8K48xLE0Xf1PTizPjGuH4sX6wQVTNvLSDeEToIvH3urWR4i6T06VAZhIYodO8
	 G7Zq1LbX9ixKs0j0mUr+p3Adaf3pA7PMF5zRKPv+Nkon677SL5ONiNKuSsPDq/aPaIMMT
	 JFyk9guImZKmJIqo0x1j++9RocXPwRVjNJf29kWhkL6ZEURGFtKuPjNfmz3GXuGrCcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=TtPB47yE;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C09D606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 14:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C09D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=TtPB47yE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796826430; x=1797085630;
	bh=qAQkCp+T8fZW4zJ5U/upV0B+jVLvgrRG+9ONvC5q/Vs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=TtPB47yEMrtgVbLlycCPw1hNHJFhYmZSZqtXzXwL4KG4oQpvCTFhjp8+rCHYz2QMf
	 fp9hEF5Sz+zOQroSettnIAagTEMNg1L6sTE1u56rjaHrFZJFi2EDTByYTdwScUmkxc
	 V+ZAT1AMSpSYNqLNkkbGvgcf9yBS5zvkrfmUVRWnNjYGIxgLE31Yvm42Z3J9Nori8m
	 32GX5CE01+Zwggpbfud6LQziP6xAIM8IUqBxb2K6Vm+dqvOUiVzlBus3t8+/6rGwSS
	 CWYZWxX1zLA41b1QW8J0lMS4iyISr2+Qjqtbq3CwSMuY9dR6xD1g/VPlGni5+cYmXd
	 nLojnyYZpyUbw==
Date: Wed, 09 Dec 2026 14:27:05 +0000
To: Patrick Steinhardt <ps@pks.im>
From: ocampeau <ocampeau@proton.me>
Cc: "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [PATCH] receive-pack: run receive-report hook without a requested report
Message-ID: <sFJAtQb_qV1-HJfsSz2Z_5H45nruRJUUrWcGNDCiX4hCWjJokA_ZtV4e53Wkf_-lhDxuWNNMGdIrEIbtQWjOQygSH1TOswinsOc1yUEVKGg=@proton.me>
In-Reply-To: <axe1yUWkGscM1wjA@pks.im>
References: <20261207185818.55404-1-ocampeau@proton.me> <axe1yUWkGscM1wjA@pks.im>
Feedback-ID: 137532455:user:proton
X-Pm-Message-ID: f47a027d9144389ebc783fb771b6a6ec71f935f9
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


On Tuesday, December 8th, 2026 at 2:46 AM, Patrick Steinhardt <ps@pks.im> w=
rote:

> On Mon, Dec 07, 2026 at 06:58:23PM +0000, ocampeau wrote:
>=20
> Disclosure: Olivier works at GitLab, so my review is potentially biased.
>=20
> > git-receive-pack(1) runs the `receive-report` hook only when the
> > client requests a status report. The hook runs after reference
> > updates have been applied, so it can observe the push outcome and
> > adjust the report before it is sent to the client. When the client
> > doesn't request a report, however, the hook is skipped and cannot
> > observe that push. This is problematic for hooks that need to act
> > on every push regardless of whether the client is interested in its
> > result.
> >
> > Always run the hook after reference updates, regardless of whether the
> > client requested a status report. If no report was requested, the outpu=
t
> > is discarded.
>=20
> Yeah. This use case is a bit funny for the outsider, but we need this
> functionality so that we have a point where we can learn whether the
> push was successful while retaining the ability to still report failure
> to the user. That needs to happen after we have received all objects and
> after the references have been updated already, and hence we do this as
> part of the "receive-report" hook.
>=20
> But that doesn't work when we don't report anything to the client right
> now, hence this patch.
>=20

I realize my commit message could have given more context. Thanks for clari=
fying here.

> > Signed-off-by: Olivier Campeau <ocampeau@proton.me>
>=20
> Your name in "From" should match the DCO, but right now you got
> "ocampeau" there.
>=20

Oh good catch. I investigated this mismatch. My git config is correct, but =
apparently protonmail tampered with the message before actually sending it.=
 It replaced my name with my proton username. I'll find a way to fix this f=
or next time.

> > diff --git a/builtin/receive-pack.c b/builtin/receive-pack.c
> > index 4f8f58950a..176fc273eb 100644
> > --- a/builtin/receive-pack.c
> > +++ b/builtin/receive-pack.c
> > @@ -2507,26 +2507,6 @@ static void generate_report(struct strbuf *buf, =
struct command *commands,
> >  =09packet_buf_flush(buf);
> >  }
> >
> > -static void report(struct command *commands, const struct strbuf *unpa=
ck_status,
> > -=09=09   enum report_status_version version)
> > -{
> > -=09struct strbuf buf =3D STRBUF_INIT;
> > -
> > -=09generate_report(&buf, commands, unpack_status, version);
> > -
> > -=09if (run_receive_report_hook(&buf)) {
> > -=09=09strbuf_reset(&buf);
> > -=09=09override_cmds_error(commands, "receive-report hook failed");
> > -=09=09generate_report(&buf, commands, unpack_status, version);
> > -=09}
> > -
> > -=09if (use_sideband)
> > -=09=09send_sideband(1, 1, buf.buf, buf.len, use_sideband);
> > -=09else
> > -=09=09write_or_die(1, buf.buf, buf.len);
> > -=09strbuf_release(&buf);
> > -}
> > -
> >  static int delete_only(struct command *commands)
> >  {
> >  =09struct command *cmd;
>=20
> Nit: I would have made this two commits: one commit where you inline
> `report()` while retaining the exact same behaviour as before, and then
> a second commit where you change it. That would make it a lot easier to
> see what exactly is changing.
>=20

Good point. I'll send an updated patch to address yours and other comments =
I received, and I'll split the commit as suggested.

> > @@ -2616,6 +2596,7 @@ int cmd_receive_pack(int argc,
> >  =09if ((commands =3D read_head_info(&reader, &shallow, &version))) {
> >  =09=09struct string_list push_options =3D STRING_LIST_INIT_DUP;
> >  =09=09struct strbuf unpack_status =3D STRBUF_INIT;
> > +=09=09struct strbuf report =3D STRBUF_INIT;
> >
> >  =09=09if (use_push_options)
> >  =09=09=09read_push_options(&reader, &push_options);
> > @@ -2647,15 +2628,32 @@ int cmd_receive_pack(int argc,
> >  =09=09odb_transaction_finalize(transaction);
> >  =09=09sigchain_push(SIGPIPE, SIG_IGN);
> >
> > +=09=09/*
> > +=09=09 * Run the receive-report hook even when the client did not
> > +=09=09 * request a report, so that the hook always learns the outcome
> > +=09=09 * of the push.
> > +=09=09 */
> > +=09=09generate_report(&report, commands, &unpack_status, version);
> > +=09=09if (run_receive_report_hook(&report)) {
> > +=09=09=09strbuf_reset(&report);
> > +=09=09=09override_cmds_error(commands, "receive-report hook failed");
> > +=09=09=09generate_report(&report, commands, &unpack_status, version);
> > +=09=09}
> > +
> >  =09=09switch (version) {
> >  =09=09case REPORT_STATUS_V2:
> >  =09=09case REPORT_STATUS_V0:
> > -=09=09=09report(commands, &unpack_status, version);
> > +=09=09=09if (use_sideband)
> > +=09=09=09=09send_sideband(1, 1, report.buf, report.len,
> > +=09=09=09=09=09      use_sideband);
> > +=09=09=09else
> > +=09=09=09=09write_or_die(1, report.buf, report.len);
> >  =09=09=09break;
> >  =09=09case REPORT_STATUS_UNKNOWN:
> >  =09=09=09break;
> >  =09=09}
>=20
> The changes look quite straight-forward to me.
>=20
> > +=09=09strbuf_release(&report);
> >  =09=09sigchain_pop(SIGPIPE);
> >  =09=09run_receive_hook(commands, "post-receive", 1, NULL,
> >  =09=09=09=09 &push_options);
>=20
> I think you should also update githooks(5) though, as this behaviour is
> not exactly obvious.

Sure, I'll do. Thanks for the pointer.

>=20
> > diff --git a/t/t5412-receive-report-hook.sh b/t/t5412-receive-report-ho=
ok.sh
> > index 2f6515b5f0..5c6f8bc9bf 100755
> > --- a/t/t5412-receive-report-hook.sh
> > +++ b/t/t5412-receive-report-hook.sh
> > @@ -254,4 +254,66 @@ test_expect_success "hook stderr is relayed to cli=
ent via sideband" '
> >  =09test_grep "remote: hook-stderr-message" out
> >  '
> >
> > +# Send a push that updates main from A to B to receive-pack, with the
> > +# object-format capability only, without requesting a status report.
> > +push_without_report () {
> > +=09caps=3D"object-format=3D$(test_oid algo)" &&
> > +=09{
> > +=09=09printf "%s %s refs/heads/main\0%s\n" $A $B "$caps" | packetize_r=
aw &&
> > +=09=09printf 0000 &&
> > +=09=09printf "^%s\n%s\n" $A $B |
> > +=09=09git -C workbench pack-objects --stdout --revs --thin
> > +=09} | git receive-pack --stateless-rpc upstream
> > +}
>=20
> I quess you have to drive this push yourself because Git would _always_
> request the "report-status{,-v2}" capability? An alternative would have
> been to adjust the server-side to not report those capabilities, but we
> don't provide an obvious way to do that, either.
>=20
> What's a bit unfortunate is that it doesn't allow us to verify whether
> the client-side would detect the cancelled push. So a test like this
> here might help:
>=20
> test_expect_success 'hook failure propagates to client without report-sta=
tus capability' '
> =09test_when_finished "rm -rf upstream" &&
> =09git init --bare upstream &&
> =09write_script upstream/receive-pack-without-report <<-EOF &&
> =09printf "%s refs/heads/main\0side-band-64k object-format=3D%s\n" "$A" "=
$(test_oid algo)" |
> =09test-tool pkt-line pack-raw-stdin &&
> =09printf 0000 &&
> =09git-receive-pack --stateless-rpc "\$@"
> =09EOF
>=20
> =09test_hook -C upstream --setup receive-report <<-\EOF &&
> =09exit 1
> =09EOF
>=20
> =09test_when_finished "git -C workbench remote remove origin" &&
> =09git -C workbench remote add origin ../upstream &&
> =09git -C workbench push origin $B:refs/heads/foo \
> =09=09--receive-pack=3D"\"$(pwd)\"/upstream/receive-pack-without-report"
> '
>=20
> Curiously though, the push doesn't actually fail. And honestly, I have
> no idea whether it even should when not receiving status reports...?

That's a good question. My understanding is that the `receive-report` hook =
does not control the outcome of a push, it only controls what the client se=
es (the report). So I guess it should not fail the push.

Is that correct?

> We probably could detect failure via SSH by using the exit code, but we
> don't have that ability when using smarthttp as a transport as there
> simply is no exist code.
>=20
> In any case, in that case it doesn't really make sense to add a test for
> this specifically, as we have no way to signal failures to such clients.
>=20
> Out of curiosity, do you know what kind of client does this?

It would have to be custom clients or third-party tools/client, but I have =
none in mind at the moment. But a Git server can=E2=80=99t control which cl=
ients push to it, so because third-party clients can disable receiving the =
report, the server should support clients that doesn=E2=80=99t request a st=
atus report.

>=20
> Patrick
> 
