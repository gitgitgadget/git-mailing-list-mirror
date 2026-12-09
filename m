Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855296;
	b=oPlr4lBt2Eds4RJvJOBK/qWasQHB7nd8GwFBGx8WtocD/Y/E+FyO6EsDctl0lrsJ6rHY
	 pMkGZWxilqo2ReZXZuBo6mGbFs2dtg1Znu6EOGqpdBObFo0D9zOrDwo+3XCIxDq5R1mW8
	 Za7ZGZrHC7kZeIH3ieWu7Ad4XeEGQCZu7JaUYx+AoWVgTAHyCmHuS8CCZH+abz8KWLRc4
	 l5nkWaYj9pitTicstSdE7hnb9C9OViB0pv9hvWEkhq4jGyb+e8RtXFbs3cVhS1XXZZjM8
	 skmqgX8L5aLTmEW9iQwXyq8JbhyxaoPXzN8lCeAY/E0J5O3o8Sbp5FvctCa59FdkjJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cXtVk4Ow3DVjNhiygU6/ndyCpWlKuBEP9+lCGSIJEKc=;
	b=fBGf9L8eJ2mE6BhN1v3iZwe159CqgXSHFESCvSA6rp97U69fkLrkvBVC5uWZI6ViNczU
	 sDS9DWKQ6/DPI+wsQRZBL72cs4qHqtpRihwJnlY8CN7NBzCPk2Bc4KxGGKOzhalLerSfy
	 4evflvE8N+5NC6wjgiLTDaSk2b2A1GkuRgcFmUxKqazahCBtuQHSDPz41tOMiaAJ41mGx
	 UMl63UGfM5m94aL69VV/MuUwHWraUQi+S6fxp/oUPUC6uQ+SVlfaUWaXwfr+3NbwHHD2Z
	 4LohXSNsiU6UlLl6FbHY3emCYtozkB61KgrHxOxJE84ZF+Ggb3FOTQQWx4uqtwn6nSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEu5TSWY;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8223E606A31A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 22:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8223E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEu5TSWY
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ad099391dso656806eaf.3
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 14:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855295; x=1797460095; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cXtVk4Ow3DVjNhiygU6/ndyCpWlKuBEP9+lCGSIJEKc=;
        b=XEu5TSWYMdgVJgTS1lKvMjPLIuXrSKoc/Q7C6jDEmaQVZn8rV16ySfbHaafjSWC8Ak
         Q+9bNJw9UyJQ1xZt5Zgx1aK1nWOM6LWyuqRa7wmNssFuNtZY7UL7GXOf3BZWc8/N252Y
         47xPDq4gwmzw4vTfC9Lz1Lgc51AlawSwkWNF/rLXYpOgr+a1AOJQ2Qeg9PgYxYKQZfzq
         6KBQcoWboQDKhWtbfX1lNpZY+L+96iMdLZj1rMHbTrknEJX5YmNyI4nXa4BG27Zdqj1G
         o5RN/sE0wxPotmPse8tN8zymdmUQGwsA/lkn+0CECpI39CAdAf8K/Bdlc55dj1kaiBNQ
         FibA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855295; x=1797460095;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXtVk4Ow3DVjNhiygU6/ndyCpWlKuBEP9+lCGSIJEKc=;
        b=o7yhgvbc7Bz26hbP+CRwDNB5qwC3DJ9jg+0OD3UPr7P9ki0IhFdZiVZKWIkVVuVUnd
         84mmRDlKO52gq2WBoYdCX3GPoKsm2q7x9m7H2p0OWeYR6aaA8o6CeUNdQavpSuwoUQ3K
         zOemrU5EocZhQGXz80AcovuRp6qpTsKDyOzN50fwmCLfQ4kp7wIfjPl1tysKtgI/FjAx
         7gMrq+UQ4wClOm04RzU8xqYg0aTSgJoVvR1VExeAAx4VcEG2XMjmEZRBS+KSsKQGIcuJ
         HsoKsaZRKafCnDyepF7bpCgjQ81SXwuDcH2ewsQvl8k4JlFnsJ9QQ6DiTKD9rSte15Rt
         llvg==
X-Gm-Message-State: APuU4Z/SIN22LzY4JsLl8/2jiRcIpw5O4MbPOsq/Q+4rSrkeJBig+nh2
	HrqsuQjKp6WfxCQyFoU62odjrEOaHdk80weMaoVD02UArUU7fgO9RFIzdMutqA==
X-Gm-Gg: AZFdTZcrz6J07SNxyZmOASWm75ionadsMuzUQ17puySFgzzGk56KXVaOaspr7h/5wNJ
	E4+azcS1kBuysbpIM6M9Bu6XcJe29AJdIt1Ukm3D2c/NIQxjHwTvdSrEpGZTKrfpA9TXcZ9QpQQ
	v1FQiegWbhwYiGntbcM0Buqi7wvKVl+2XvOxSlRpYKb/fpJkOuab8MY7PXCmQaoFQZ0hMcCI0vr
	hIj/aj2O5o0tRWFqbmUDaTC0QtxBo4A9yyoKwOgw5fJtXBVobQh28APEoL/JILjXVZ29OySbEej
	c49/boJC3QcfIf4+4V6NefxnWiHq5DfQXmA0Ulgz+c5Vs8bR1G1ANaxiyzOi6acg9tW1/CG5ZcL
	x/MW+tPfXUWKYBnCNTS+sC/fJIFIHKukmLTM9iCi0liYynsmoVKwoGteucCE3OJ8AVbMN3PE4Ur
	AC0vdFjW2Ysa6k5xKUSS8MOFNU2wAzFufjZPO6KJNx7puuoG6OGBSwtEyWsn+2aR216jSl/fEJi
	//zamNrUhv++3gs/bMD1QYCSk7j4uh8wWc0J4+zLAUiak4SQDk+X7KqpnQfpKOVnIgyI36QK4op
	1d7sd4qc8MhdpTaN/xn7XYAX0Y2F1Lv1QHYH1PY7lh5acxCmCK5eCw==
X-Received: by 2002:a05:6808:1823:b0:57f:8573:1da2 with SMTP id 5614622812f47-57f93b40659mr3712825b6e.1.1796855295341;
        Wed, 09 Dec 2026 14:28:15 -0800 (PST)
Received: from localhost ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc185esm2649350b6e.2.2026.12.09.14.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:28:14 -0800 (PST)
Date: Wed, 9 Dec 2026 16:28:11 -0600
From: Justin Tobler <jltobler@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 2/2] fetch-pack: respect fsck config for deferred checks
 with packfile URIs
Message-ID: <axnNgQGJp3oE8VU2@denethor>
References: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
 <20261209-pks-fetch-pack-honor-fsck-v1-2-9d88085ccf7a@pks.im>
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
In-Reply-To: <20261209-pks-fetch-pack-honor-fsck-v1-2-9d88085ccf7a@pks.im>

On 26/12/09 10:59AM, Patrick Steinhardt wrote:
> As explained in the preceding commit, we need to handle consistency
> checks specially when performing either a partial fetch or a fetch that
> involves packfile URIs because we may not have all objects available to
> us. Another special case though is that we may also defer checks for any
> ".gitmodules" blobs: when we have a tree that refers to a ".gitmodules"
> blob, then we also verify the format of that blob. But same as for the
> connectivity checks, we may not have all objects available to us and
> hence we cannot handle those checks in git-index-pack(1).
> 
> Instead, we ask git-index-pack(1) to output ".gitmodules" and then
> perform deferred verification via `fsck_finish()`. But similar to the
> bug fixed in the preceding commit, we don't honor "fetch.fsck.*" here,
> and consequently we may flag ".gitmodules" files even though the user
> has explicitly asked us not to.

Ok IIUC, we are talking specifically about the deferred fsck check
performed on ".gitmodules" blobs. These checks were not taking into
consideration user fsck consideration and here we want to correct that.

> Fix the bug by propagating the configured fsck message types into the
> options struct that we pass to `fsck_finish()`.
> 
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  fetch-pack.c           | 21 +++++++++++++++++++--
>  t/t5702-protocol-v2.sh | 32 ++++++++++++++++++++++++++++++++
>  2 files changed, 51 insertions(+), 2 deletions(-)
> 
> diff --git a/fetch-pack.c b/fetch-pack.c
> index a91fafb85c7..993db850469 100644
> --- a/fetch-pack.c
> +++ b/fetch-pack.c
> @@ -1130,6 +1130,23 @@ static int cmp_ref_by_name(const void *a_, const void *b_)
>  	return strcmp(a->name, b->name);
>  }
>  
> +static void fetch_pack_init_fsck_options(struct fsck_options *options)
> +{
> +	fsck_options_init(options, the_repository,
> +			  FSCK_OPTIONS_MISSING_GITMODULES);
> +
> +	/*
> +	 * The message types are formatted so that they can be appended to
> +	 * "--strict" and "--fsck-objects" and thus have a leading "=" that we
> +	 * need to skip.
> +	 */
> +	if (fetch_pack_fsck_objects() && fsck_msg_types.len) {
> +		if (fsck_msg_types.buf[0] != '=')
> +			BUG("expected that fsck_msg_types starts with a '='");
> +		fsck_set_msg_types(options, fsck_msg_types.buf + 1);
> +	}
> +}

IMO, it feels a bit awkward here to parse `fsck_msg_types` into a
`struct fsck_options`. Part of me wonders if it would be better to have
`fetch_pack_fsck_config()` parse the configuration directly into a
`struct fsck_options` and the `fsck_msg_types` be set from that.

I'm not sure that would really be much better in practice though, so
this may be fine as-is.

> +
>  static struct ref *do_fetch_pack(struct fetch_pack_args *args,
>  				 int fd[2],
>  				 const struct ref *orig_ref,
> @@ -1264,7 +1281,7 @@ static struct ref *do_fetch_pack(struct fetch_pack_args *args,
>  	} else
>  		alternate_shallow_file = NULL;
>  
> -	fsck_options_init(&fsck_options, the_repository, FSCK_OPTIONS_MISSING_GITMODULES);
> +	fetch_pack_init_fsck_options(&fsck_options);
>  	if (get_pack(args, fd, pack_lockfiles, NULL, sought, nr_sought,
>  		     &fsck_options.gitmodules_found))
>  		die(_("git fetch-pack: fetch failed."));
> @@ -1697,7 +1714,7 @@ static struct ref *do_fetch_pack_v2(struct fetch_pack_args *args,
>  	struct strvec index_pack_args = STRVEC_INIT;
>  	const char *promisor_remote_config;
>  
> -	fsck_options_init(&fsck_options, the_repository, FSCK_OPTIONS_MISSING_GITMODULES);
> +	fetch_pack_init_fsck_options(&fsck_options);

Now the fsck_options take into consideration any existing configuration.
Looks good.

>  	if (server_feature_v2("promisor-remote", &promisor_remote_config))
>  		promisor_remote_reply(promisor_remote_config, NULL);
> diff --git a/t/t5702-protocol-v2.sh b/t/t5702-protocol-v2.sh
> index e5e73eb4077..36ac62c78f8 100755
> --- a/t/t5702-protocol-v2.sh
> +++ b/t/t5702-protocol-v2.sh
> @@ -1537,6 +1537,38 @@ test_expect_success 'packfile-uri with transfer.fsckobjects fails when .gitmodul
>  	test_grep "disallowed submodule name" err
>  '
>  
> +test_expect_success 'packfile-uri with transfer.fsckobjects honors fetch.fsck.* when .gitmodules is separate from tree' '
> +	P="$HTTPD_DOCUMENT_ROOT_PATH/http_parent" &&
> +	rm -rf "$P" http_child err &&
> +
> +	git init "$P" &&
> +	git -C "$P" config "uploadpack.allowsidebandall" "true" &&
> +
> +	cat >"$P/.gitmodules" <<-\EOF &&
> +	[submodule ".."]
> +	path = include/foo
> +	url = git://example.com/git/lib.git
> +	EOF
> +	git -C "$P" add .gitmodules &&
> +	git -C "$P" commit -m x &&
> +
> +	configure_exclusion "$P" .gitmodules &&
> +
> +	sane_unset GIT_TEST_SIDEBAND_ALL &&
> +	git -c protocol.version=2 -c transfer.fsckobjects=1 \
> +		-c fetch.fsck.gitmodulesName=warn \
> +		-c fetch.uriprotocols=http,https \
> +		clone "$HTTPD_URL/smart/http_parent" http_child 2>err &&
> +	test_grep "warning:.*disallowed submodule name" err &&
> +
> +	rm -rf http_child &&
> +	git -c protocol.version=2 -c transfer.fsckobjects=1 \
> +		-c fetch.fsck.gitmodulesName=ignore \
> +		-c fetch.uriprotocols=http,https \
> +		clone "$HTTPD_URL/smart/http_parent" http_child 2>err &&
> +	test_grep ! "disallowed submodule name" err
> +'

And the test here simply ensures that the fsck performed on the
".gitmodules" blob respects fsck configuration. Looks good.

-Justin
