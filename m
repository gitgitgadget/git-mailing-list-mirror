Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960063;
	b=D9+c3X1QM85W/4PmpSPjfdKaFXSWqkVGGZFy8QIX1C9rUzOFtIqNZoubrRvcH4AFvWgE
	 Q1Uw5AVSM27E4Dn9cfVRUot5OVnpZxcAob/01k0u5apnILOFu7kBf/dVVuTk4TWz2Az60
	 +oPFSSpSH38ZXa2yovKkUeO5SWVNGBHRCJmDpEJLa3A0ZwArzfEmNxPcfy2JXhGGIkLzK
	 +zuZrqBxkNlGlE+2UWDjwh+lpLk1o+ZvAHiqiOF4qHOfKxW0p8lw9O3o8GTPGjOWEKazV
	 UAaMTF1hj7AqsWnSkiu5Nz3vz/m8YCFMKBcUOJ6h8QzKem0f6n3y+rsMl+y8xOPMInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-PGP-Key;
	bh=a7L3eu1xDCy4KzR5B2kTKUD/FQKtCqaivdrg1n0J3I8=;
	b=IquqFbTbQWBMGjwDMnSrQ1+McmBAgKb2yY0p1cbgEKkQJRNXQhBKSaopX7GquN7oyIfO
	 eZlwfZZXjmr9xeiQ5dYbieWwj15C1JfR6QDH6zf8Ay6mvY7NUoMln8V8uVpu5vUUQaP1/
	 aPpxV0CmWamdzMY+9HAkMOllow7uBNLAARYs+9g1wlHBIloo19M5+RnKZqAlgMdUgZaBv
	 mzm0QCpMRKL8dwkkWOWCcDUBwLvCBTLtU5mhJk2XMFW9YaOBCoggL3xFmqQJnJp778pJU
	 gFdUsTtFuRvpQyRFJXq5w7YBFam08XwCdeylsIVxcpjNCe9I0GJO2//9DxggYFvjq/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tylercipriani.com;
	spf=none smtp.mailfrom=tylercipriani.com;
	dkim=pass header.d=tylercipriani-com.20260707.gappssmtp.com header.i=@tylercipriani-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=P8LvOZjJ;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EA7606A680
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 17:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EA7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tylercipriani.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tylercipriani.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tylercipriani-com.20260707.gappssmtp.com header.i=@tylercipriani-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=P8LvOZjJ
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-58640fc199eso431492b6e.0
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 09:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tylercipriani-com.20260707.gappssmtp.com; s=20260707; t=1797960062; x=1798564862; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a7L3eu1xDCy4KzR5B2kTKUD/FQKtCqaivdrg1n0J3I8=;
        b=P8LvOZjJQ9cZGFI5lcAmmmlLXfy9Db8W975k2qzgvb+OvPb9vNp+7zA06xlnjiTdVM
         r6bR1GeOxv7J7/qsRuUL8UEIuRuIEyOxo2YQlOx/hPp4Z30oBg06NW2PT0K4d8+VGTj8
         vdfwmHkVgdrXPFcgDKWXnKtrpKUFo0ECHK9hg/qk0OXybA2/cqwTK9IJ5zknXYnf9EVU
         7Qw6bgmTqzhcLIpjNEfdMYOpiM8VPiDRXQ7W5JhJogDxcjbRV9CIMErkhJndZtNiImQc
         59QZDsZXTqhhiUBU3bMpOqtjy13X+Wq+ehDKb2C1Qscdx19pYhllfIdBTorLSSKCowT1
         clvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960062; x=1798564862;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7L3eu1xDCy4KzR5B2kTKUD/FQKtCqaivdrg1n0J3I8=;
        b=ZAGGGDUT5JUZ0fhubEpw70WGFsKRNFdoxy83IOZOR7iL5yDiigTcMfw/5qCeo4WJgD
         jRG9h9N8FGROHCg4DXcfPZMr428FGE91W8QG+RvXoeRrRZJArQZQH4csXcU90RSBxxZ3
         gUWJpY+NHWPAvWaruxPBiW2xWbJMTI+z6tL2AjO8nYcAlqjb3wMuNAR0AptpOZTZ1omL
         CDfrFTUvnck5NU1LVJHoRBa0ONRwQQMU9Q/++NO7yHVItmnmXPLMFb0+hRyzzDLge+QV
         YACGsx0AzjMDGe7obdHKsnXYqRP+7Lwspfyf4GH0Rkx8D1L6UtKcbc622WYEeiZ+bukD
         Dg0g==
X-Gm-Message-State: AB4q+uHzc7ZxGHtb8C8IaB0TMgb+qusxOmQr5bo3eRuiAFSSVYfLpbbo
	NCsQITu1edJoERJ8OJaKsSdjU1b4gKv0nyVHZR0ZF4RFoxpqyrEZwj/gsGG3Cp0XEow=
X-Gm-Gg: AZFdTZeVbjsPi/5AdPVPokYkftBUTD0kzZTPc6I+Q/QmTuUdM976U/YKoBDvv8f2vxq
	6VSL7MSPwphcdTTwyls1CK5F8owfHGwgmnAHjEwLYfqjHGht66O4UlXPOC7hcCvvRXz2Kw2l1YJ
	uZ1pEjkzV9GSXy/cnr+/srluJmFIZq0OMkeT8jnRgWgJQd3IsajxMXHJwYFcRA2lX2x64meLr2/
	mNbDl7fYdtkgg5h+7iyfzHuBQ9HVGlE8A08bOKRcTYbz+kfVJruCEOuxHIXOfhpSZu9Wwsn0V7Z
	AjOiBiT0CFKbMLHMJIDnHOjVyifXrtJ96LBumvNyZIFbxbqjVhdkV/SUnE6PkWlbEcCrK+VPKd9
	BcafZnEX7HMRFSTD6Y3dRDyxQxG/K0oEmc0j+wWM2aJ39GuuSEbZl1NrMOyVz/BUBWVY9/wsEOR
	ZWnjpLvN8Li61WnyVuA90IzhkoixhIoZ2fcW/Z1+jDS23Ex84XNVIOAfbDFt5dAO8CdxqyKqiPj
	SHVIYKA4yAjuXMq7VmcY121Ab+VNwNlEeXkR5l5DZhuGvQ0d7FSYEn6uHsbm6VBudH8NTh5RLI8
	ot0hAGVmpxqs/xAK9sNP5Ylo0taTDbJNUqDLlNY8RflojZKuR0wM
X-Received: by 2002:a05:6808:f05:b0:56a:dc07:f218 with SMTP id 5614622812f47-5899d4bba95mr2161921b6e.20.1797960061851;
        Tue, 22 Dec 2026 09:21:01 -0800 (PST)
Received: from localhost ([161.97.204.248])
        by smtp.gmail.com with UTF8SMTPSA id 5614622812f47-587d1da5a05sm4304146b6e.1.2026.12.22.09.21.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:01 -0800 (PST)
Date: Tue, 22 Dec 2026 10:20:59 -0700
From: Tyler Cipriani <tyler@tylercipriani.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Jeff King <peff@peff.net>,
	Michael Montalbo <mmontalbo@gmail.com>,
	Eric Sunshine <sunshine@sunshineco.com>
Subject: Re: [PATCH 3/4] t/greplint: move parsing and token check to library
Message-ID: <ayqxe06LXz04sKWl@localhost.localdomain>
References: <xmqqjynueq81.fsf@gitster.g>
 <20261025063508.3026136-1-tyler@tylercipriani.com>
 <20261025063508.3026136-4-tyler@tylercipriani.com>
 <xmqqsdzq8gt8.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <xmqqsdzq8gt8.fsf@gitster.g>
X-PGP-Key: https://tylercipriani.com/018FAC02.asc

On 26-12-22 06:28:03, Junio C Hamano wrote:
>Tyler Cipriani <tyler@tylercipriani.com> writes:
>
>> Move greplint.pl's parsing and token check work to a library. Modify the
>> greplint.pl to use the library. Break out actual checks into
>> check_tokens() sub.
>>
>> In preparation to combine the work of chainlint and greplint into a
>> single parser invocation.
>
>The commit log reads a bit telegraphic and mostly narrates the diff
>instead of stating why check_tokens() needs to be separated and that
>standalone greplint.pl preserves its existing behavior.  Perhaps
>something like the following would be clearer.
>
>    t/greplint.pl currently owns both the ScriptParser subclass that
>    drives test-body extraction and the token-stream checks for bare
>    'grep' and '! test_grep'.  As a result, other tools such as
>    chainlint.pl cannot run greplint's checks on tokens they have
>    already parsed.
>
>    Extract GrepLintParser and its helpers into t/lib-greplint.pl, and
>    factor the token-stream check into GrepLintParser::check_tokens()
>    returning a list of formatted error strings.  Keep t/greplint.pl as
>    a thin CLI wrapper around the library so standalone runs preserve
>    their existing behavior.

Much clearer for a standalone commit. I'll update (near) verbatim
(s/currently// per SubmittingPatches ;)).

>check_tokens() returns error strings without a trailing newline, so
>printing "$_\n" works as expected for lint errors.
>
>ShellParser::expect() however also pushes "?!ERR?!" parse diagnostics
>onto $self->{output}, and those strings already end with "\n".
>
>Earlier greplint.pl ignored $parser->{output}, but now a syntax error in
>a script will print that "?!ERR?!" line with an extra blank line, which
>may look ugly.

I'd missed the ShellParser::expect() "?!ERR?!" lines, thanks. The extra
blank line is ugly.

To get rid of the extra blank line, I can change:

- lib-greplint.pl's check_tokens() to return "\n"-terminated strings
- greplint.pl/chainlint.pl print check_tokens() problems as-is vs.
   printing "$_\n"

That change to check_tokens() would mean GrepLintParser, ShellParser,
and ChainlintParser's all have "\n"-terminated strings in
$parser->{output}, which is nicer.

Since we're now printing "?!ERR?!" lines in the standalone greplint.pl,
too, I want to add the filename in that message like chainlint.pl does.

>Otherwise the split into t/lib-greplint.pl looks clean.

Thank you.
