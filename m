Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715999;
	b=sTxcATRjJGXV1IV0TYA1CE5oUXTZNor/Q+Fyyf9M9/bApCRls6ssOOOQUrU9QgTGXICr
	 hyGv/xL6SdrgjMM/IWxxVrkgN+qx8I7wZ4WPdvck7RhdBtEI+urHE14/m+f0XDiFKJzQk
	 ATX/BSYobcwLdZPX5HsA8igByIWN5YdM5xAQsnfjnPw5t0VLX7ce7AR8XF+LhcfDsxqNs
	 z/A3MRXEDbUFdcU3qsHGQwGgJPfvH0/Uh71fIJaskkrli9s6m6wLPfbZ5L/bQC1pczS23
	 54ziOHNxujS7EqNh6NVyb+Q4fosEtjgf+OMrXMtiaKJBrU41lyp93CRM/8q0oPCZ3wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715999;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4DsIT0BIUKmAPjzXaVvUThJPii3VxkHEiL9uMEA/Q+k=;
	b=Ch2qRyXoSfUBeBHcb/Y3brdxmHxHsQCenPehAIkRbeloUlEbSpBNiL21MEwoF9mdvWG7
	 eUjVwqdGD1FSmS5OF8Ie0Ko1g6FG930Rjk08pxe7Odiac/tCxCK/8C2efqlv4SYtUvwLE
	 GugxqhCcXOGb13ugmlKrVzHkfKN+nblMpdPCRwh1HXuZy4Ul4OMaLilR3Nyd/28FvKLIN
	 Do3TpFQwmwp6sFHSOyqGA/RgHi4JrOHVJ+9xJSv69lSgSTt5/+lpBV+mVd62WDetsdK7q
	 TjWOc6Ab3uahK05dGBcgnIofaPKe6aCJyOxcZpgxWFxSyfxxtZTM/BOgkZxU4aF0sjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=frmBV8Cc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="DY/yl7bJ";
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCB1606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 07:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=frmBV8Cc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DY/yl7bJ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 10CC11D002BE
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 02:46:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 02:46:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796715997; x=1796802397; bh=4DsIT0BIUK
	mAPjzXaVvUThJPii3VxkHEiL9uMEA/Q+k=; b=frmBV8CcVH79iwaGbmuysJ4d0F
	tHkTsQkiCQm84FDLdkb7AWoSq7I1XJnF5T2gJPr5MlzhJkiZ1/6f4DWbD5PXhOTQ
	p8l3+RMH1Z/qHfvdUpJpU1w5hDw1MSj8ID9kVi49jtma7zaeV8HtXqCotIDV50lm
	q9Bli9hTA+cbPpTs5OeBDmw5y7G7wdKi8ZP+bH+sy6WyZNIWdVRd9+xYdH57rmtN
	lDljFETlD0y6BTp3sHu4343HNcb0MsEOKSImy8MqNt8Cb8pbhRFZiPnOzXaqYb9K
	RrrKJVHcrRvb3DcE6QTIz3hFeB/BNZo1WBU8V3fo8lCh46uYxyfBmzaz6wUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796715997; x=1796802397; bh=4DsIT0BIUKmAPjzXaVvUThJPii3VxkHEiL9
	uMEA/Q+k=; b=DY/yl7bJPOSTy3KwWQD8TJiW6Vv3Z4uGstKJ6U1EHt2e5JxFT8k
	SntMCcDGueAB51d62EDNP9A0gzf4Dz8ao2r9TJVCRL0qZ8VUVeCfphJ5z3e+qNgG
	8OWLHMs7QxLbemIEqrASJGiI8t4FrlWLGZQ58kZyEyHFLfjLNRHL8Tg33KFkcvoF
	iOQEyI43EjH+Yvi63M0mtiSRdz9AU3Ka2bSnSIvtjDx8Y5SVk2jO2oYWhODv8yCk
	TfblRO3m6HYFMVGzEPCjg9t3Z2fJfpcSHV+q2h0NOTan6XGh34zf56QEEDxaDDiL
	p/RVARrczT/33ft8KPLEFMCgO8MsNHanrnw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796715997; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:HgdExJl4UoFJnsgXW8KxM9jZOClokClxFv+r1ZDEeBIIi4J
	ALU51NiB7St3D8y7Pd5YDj5dafqeg86o9lAXkjAH8QEZiRyDRw5ZsixWBFdQp0n3
	kgRoQrtsIyxItlHtXY47MxaLC+AcfLWzI89Ky49/H48qpKyqFaY5gtlGPl4DL3o9
	lDOjtrHryfbGekcHSqEtkbqg5HBjiJhlLRl25hoNiQHUb89bCifjrkWrscDsyJEk
	hnkD6ywGFK0ymkbnm/wJl975Bb77MXdz0uNsjA1W1fs9JPPVMoHwK9HevUE/FaEc
	d/bslNeJlBVZZmoB9Ewf3pILGCje8dZ5xlvrJdw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Lag0Gtmv+6iUXZQLmHl1sZxIjR0VyrpY15z7btlBfmY=:CGpd+OyH8KqrBHl1ISyUrVHcr6l1Xrx3uePzH7Vu/D8=;
X-ME-Sender: <xms:3bUXa-ytaXjy_Z_zcYljOWgRPQVAvfF-n6ez2kSQFT-TNO6dFASkXQ>
    <xme:3bUXawS1ZA3goXpIZHjseLmNh1W0dY_SpxMf9LeEK6ZFLyHtGecz78JyZx7HKoIFF
    vW_MqNiDMYdMMIdgnw7ilecOsRraQu1woXuIognL2zTfdhinOaOF6k>
X-ME-Received: <xmr:3bUXa9-ge7pSCEuA_cgw_aU-sOkegu45ugbtnovJdhIP9XqTPXXWOg>
X-ME-Proxy-Cause: dmFkZTGhHlc9LfNMeYZkoOOHTU3aXWN2KklaqURaqdY3hih3wRajmjBiplTY6We6zMekdo
    AINt3VzZWfeYGba+X6alYGm9KmxkVf0VCCLOETg5QEvsN3gExkLzsJ+RF2/7p2dmvSwoNc
    1abuutWRBEUC4/PAHI8JOljND8b2IuY7TwnHOmWbkl9SmbuExCeMAUTP1/oYjcZQc43unI
    N/Eqmnl2daIe1GynrpSdig75Mkqen2bLV8dy+Ya3uZxlPV3sOkp1XeTH9bePxlo8XmdsqI
    vOjEtZCPXxXI9pdXb+ZVZNzmou+jbLGEoodfgiCciPUamp4YLOSx6kPK+k+0x/Y+PgVCLL
    +Gd3q5FvBEMZQF+oCJXTQc+iv3FV7m4+EBcTnChfyWHE0FpfUz9va2Dl/Mvf2Jde9aN3/A
    pLH3L0mPByBLN/iukf4reI/3U6A2HA4PVC9yGc9uNrRVklwIgF2wFRX4/wPLjaubf/e5Eu
    i1d1fgMo9S2Ye8hba/ncYMiNcMTpO/GmWerQiTSgOLsUn+8uBQd04UcrO9gy3QNNsor7kV
    ZM0IIbnjZOkYLKoIcEs7WDKMM9Qe4+noi+WDNaT0M+Zqsx2TOBkFLsKzhQ1bbqvfZaPe2W
    DV+zgPYGIGjmfCBY/iUwqY2hqMLQKwO3AqgBFtce8cGBPrsbLXgN4ywPVcWg
X-ME-Proxy: <xmx:3bUXa_ohmlBh9XHfJNnh4LnlwLprQm6E2_PiYbTKCycJU25z5GhrFw>
    <xmx:3bUXaymRZdQvoB4AaIPyfyS98Y-RIwp5EaXZ6iIYYEViIu4o86E03A>
    <xmx:3bUXa-KPDa34zydomqqD10143BpzgGd164l5luxw5_I8oK-tf0t0eg>
    <xmx:3bUXa_wB-FmG_hDC0hQ6n2z_-PXp0EjncBva6OKafSFDSI2MdrQL0w>
    <xmx:3bUXayIiqNDIO2fCsgimH26CzKx__D8QthMh59DUF7PmGrys3KlckhYd>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 02:46:37 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e05052e1 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 07:46:35 +0000 (UTC)
Date: Tue, 8 Dec 2026 08:46:32 +0100
From: Patrick Steinhardt <ps@pks.im>
To: ocampeau <ocampeau@proton.me>
Cc: "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [PATCH] receive-pack: run receive-report hook without a
 requested report
Message-ID: <axe1yUWkGscM1wjA@pks.im>
References: <20261207185818.55404-1-ocampeau@proton.me>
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
In-Reply-To: <20261207185818.55404-1-ocampeau@proton.me>

On Mon, Dec 07, 2026 at 06:58:23PM +0000, ocampeau wrote:

Disclosure: Olivier works at GitLab, so my review is potentially biased.

> git-receive-pack(1) runs the `receive-report` hook only when the
> client requests a status report. The hook runs after reference
> updates have been applied, so it can observe the push outcome and
> adjust the report before it is sent to the client. When the client
> doesn't request a report, however, the hook is skipped and cannot
> observe that push. This is problematic for hooks that need to act
> on every push regardless of whether the client is interested in its
> result.
> 
> Always run the hook after reference updates, regardless of whether the
> client requested a status report. If no report was requested, the output
> is discarded.

Yeah. This use case is a bit funny for the outsider, but we need this
functionality so that we have a point where we can learn whether the
push was successful while retaining the ability to still report failure
to the user. That needs to happen after we have received all objects and
after the references have been updated already, and hence we do this as
part of the "receive-report" hook.

But that doesn't work when we don't report anything to the client right
now, hence this patch.

> Signed-off-by: Olivier Campeau <ocampeau@proton.me>

Your name in "From" should match the DCO, but right now you got
"ocampeau" there.

> diff --git a/builtin/receive-pack.c b/builtin/receive-pack.c
> index 4f8f58950a..176fc273eb 100644
> --- a/builtin/receive-pack.c
> +++ b/builtin/receive-pack.c
> @@ -2507,26 +2507,6 @@ static void generate_report(struct strbuf *buf, struct command *commands,
>  	packet_buf_flush(buf);
>  }
>  
> -static void report(struct command *commands, const struct strbuf *unpack_status,
> -		   enum report_status_version version)
> -{
> -	struct strbuf buf = STRBUF_INIT;
> -
> -	generate_report(&buf, commands, unpack_status, version);
> -
> -	if (run_receive_report_hook(&buf)) {
> -		strbuf_reset(&buf);
> -		override_cmds_error(commands, "receive-report hook failed");
> -		generate_report(&buf, commands, unpack_status, version);
> -	}
> -
> -	if (use_sideband)
> -		send_sideband(1, 1, buf.buf, buf.len, use_sideband);
> -	else
> -		write_or_die(1, buf.buf, buf.len);
> -	strbuf_release(&buf);
> -}
> -
>  static int delete_only(struct command *commands)
>  {
>  	struct command *cmd;

Nit: I would have made this two commits: one commit where you inline
`report()` while retaining the exact same behaviour as before, and then
a second commit where you change it. That would make it a lot easier to
see what exactly is changing.

> @@ -2616,6 +2596,7 @@ int cmd_receive_pack(int argc,
>  	if ((commands = read_head_info(&reader, &shallow, &version))) {
>  		struct string_list push_options = STRING_LIST_INIT_DUP;
>  		struct strbuf unpack_status = STRBUF_INIT;
> +		struct strbuf report = STRBUF_INIT;
>  
>  		if (use_push_options)
>  			read_push_options(&reader, &push_options);
> @@ -2647,15 +2628,32 @@ int cmd_receive_pack(int argc,
>  		odb_transaction_finalize(transaction);
>  		sigchain_push(SIGPIPE, SIG_IGN);
>  
> +		/*
> +		 * Run the receive-report hook even when the client did not
> +		 * request a report, so that the hook always learns the outcome
> +		 * of the push.
> +		 */
> +		generate_report(&report, commands, &unpack_status, version);
> +		if (run_receive_report_hook(&report)) {
> +			strbuf_reset(&report);
> +			override_cmds_error(commands, "receive-report hook failed");
> +			generate_report(&report, commands, &unpack_status, version);
> +		}
> +
>  		switch (version) {
>  		case REPORT_STATUS_V2:
>  		case REPORT_STATUS_V0:
> -			report(commands, &unpack_status, version);
> +			if (use_sideband)
> +				send_sideband(1, 1, report.buf, report.len,
> +					      use_sideband);
> +			else
> +				write_or_die(1, report.buf, report.len);
>  			break;
>  		case REPORT_STATUS_UNKNOWN:
>  			break;
>  		}

The changes look quite straight-forward to me.

> +		strbuf_release(&report);
>  		sigchain_pop(SIGPIPE);
>  		run_receive_hook(commands, "post-receive", 1, NULL,
>  				 &push_options);

I think you should also update githooks(5) though, as this behaviour is
not exactly obvious.

> diff --git a/t/t5412-receive-report-hook.sh b/t/t5412-receive-report-hook.sh
> index 2f6515b5f0..5c6f8bc9bf 100755
> --- a/t/t5412-receive-report-hook.sh
> +++ b/t/t5412-receive-report-hook.sh
> @@ -254,4 +254,66 @@ test_expect_success "hook stderr is relayed to client via sideband" '
>  	test_grep "remote: hook-stderr-message" out
>  '
>  
> +# Send a push that updates main from A to B to receive-pack, with the
> +# object-format capability only, without requesting a status report.
> +push_without_report () {
> +	caps="object-format=$(test_oid algo)" &&
> +	{
> +		printf "%s %s refs/heads/main\0%s\n" $A $B "$caps" | packetize_raw &&
> +		printf 0000 &&
> +		printf "^%s\n%s\n" $A $B |
> +		git -C workbench pack-objects --stdout --revs --thin
> +	} | git receive-pack --stateless-rpc upstream
> +}

I quess you have to drive this push yourself because Git would _always_
request the "report-status{,-v2}" capability? An alternative would have
been to adjust the server-side to not report those capabilities, but we
don't provide an obvious way to do that, either.

What's a bit unfortunate is that it doesn't allow us to verify whether
the client-side would detect the cancelled push. So a test like this
here might help:

test_expect_success 'hook failure propagates to client without report-status capability' '
	test_when_finished "rm -rf upstream" &&
	git init --bare upstream &&
	write_script upstream/receive-pack-without-report <<-EOF &&
	printf "%s refs/heads/main\0side-band-64k object-format=%s\n" "$A" "$(test_oid algo)" |
	test-tool pkt-line pack-raw-stdin &&
	printf 0000 &&
	git-receive-pack --stateless-rpc "\$@"
	EOF

	test_hook -C upstream --setup receive-report <<-\EOF &&
	exit 1
	EOF

	test_when_finished "git -C workbench remote remove origin" &&
	git -C workbench remote add origin ../upstream &&
	git -C workbench push origin $B:refs/heads/foo \
		--receive-pack="\"$(pwd)\"/upstream/receive-pack-without-report"
'

Curiously though, the push doesn't actually fail. And honestly, I have
no idea whether it even should when not receiving status reports...? We
probably could detect failure via SSH by using the exit code, but we
don't have that ability when using smarthttp as a transport as there
simply is no exist code.

In any case, in that case it doesn't really make sense to add a test for
this specifically, as we have no way to signal failures to such clients.

Out of curiosity, do you know what kind of client does this?

Patrick
