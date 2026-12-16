Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386015;
	b=CSlDNJtQS7KmbW3iFJcLW5j358PqLupYZFTG3Zl0xJhplm82HkC/hgxtIItM8p/iz5Fh
	 YWBnEJ6yjmwd3kpPhy5Ehwm0T8gH5lcL56uC4u0Oz7mOyIlgD6i9rB18UPZRFEL2B/SI7
	 3EN8tUHe50Ik7ptofoQ+iJNAluuRj3uvqAoLTRq0SVjtbwDYCCiSG84F8qnVKR90E7+Ka
	 0+8NGKP/lpjdn4gu99ObYruQ0HxpCldsGkpYUwiCfP91HwLNJMlIxb1fiqCLHfzUxam5y
	 IN1tJpbrf37iv4Yh2hH8qakHMH8j0ydsdXMibd/J43i61mLBzWKexK5W1wFPiDWLZfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386015;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=LUl7OJ53ogoQa4lOyMIO4VlBv/gas/LMNB5DNKkm1qQ=;
	b=sCIHFHzyk46k6gRo2Xv9pIwDluNpYGP36Tzso8xCyUrktLT3FqIW3eEqEpqzo26+uh4H
	 8Q5+tHUzhVzYMkE87gp4McwKkwVydKA35aKmb9YxG1zNavtj3QG7ao63jZtlyOa75NrV0
	 KbBTYyUZmC8TQFec1eeMfGVyl4z+IPKRuvZA/fv/ug9ajU4YRCNALpQk+lzOmkmvKUEwD
	 hSM4nNVm4eCf1yyp/mqq/sSlseRsXzCxya9F5OWMWOS241aljU7LOdjYPsbo48tiz0mWj
	 dpImS5gg1kHDLNFZcCGZI2hiuuyjQNz1UgF+yDX7nsRBYrySR/A3qDwshC/Z24wlcTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=EMxwbdKR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lOsCqd7p;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70339606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 01:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70339606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=EMxwbdKR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lOsCqd7p
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfout.phl.internal (Postfix) with ESMTP id 0EFB8EC022D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 20:53:33 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Tue, 15 Dec 2026 20:53:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797386012; x=1797472412; bh=LUl7OJ53og
	oQa4lOyMIO4VlBv/gas/LMNB5DNKkm1qQ=; b=EMxwbdKR84AJQY2iGJ3y7CBJxw
	tFId8tFO7pyH2kMoU2JcvQJIoBhKhqgp1bNM1+F4SmP9L6vL0VzAmKvtie6KwW9m
	F77/VGMUKHV4lV+nvrs9awak/SGaP9zETjBHnyu9ez9L1FYg435EKg93mfSYbLA+
	+uGiLN4jSJNbPfZT9HftXCbU/Q+9vH+KxiJ6X6WS2ex/FvRKGONoHmSOJh1YTNdT
	U7NXSIzzoOf2HBFNUSaYwzTOYIC22TZhbN1juDgBhcbd8Q18KFNRnEVpS7WEZxx1
	TgQzYals/6n1hmgFOEmTH4TsoH4ox1Z5o8TZOP8GcNdNkQA+jSLmT3p9SePw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797386012; x=
	1797472412; bh=LUl7OJ53ogoQa4lOyMIO4VlBv/gas/LMNB5DNKkm1qQ=; b=l
	OsCqd7pDAJSomLvhr+wN31jo2sorQlUl9C7X6GLOMZs4GorXBBHtglYK8vpCGK2n
	zY7fOfoeGODxvzGpm3goScEm5M4z74s5SRtIreyYounKxU2I2rDZY2+5qHSRh26W
	uhkEtmAj29IdtJyFIyyWkTfP3i+PfF9Tj4rQsNW35923RuHsKzgc2CJ9yArQm1dy
	APsO6/80XZGCngTHl6KapvmnJ6w0IQZFt0H38GQf3tPysigKoc74gTnUEOcMdKTm
	9GDFopd6InraBT0QcytxhYXz0BfqwFYhL3TmxkV3v4TxVT3ktfyOhayw4K8z0yVj
	YUTb+qBeu6B+WRn4Xn0fg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797386012; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:XYsW3n7voj0N+DPbBUAtf/jpkzXnFAZ6cqskTzm5ziuFczj
	Fm3ZHlZvNGvGlUahOI9h+6gAvab00MktSB1qKCW4v/C2bwOMZ2LiJEgCs31akTf3
	ZmwgEv2o75ikcBfw53jw78I6WCm/lSyIHUBEtSJR7GOEysjBRGNuQ1B8/690DKK4
	xEKXsdgOIvhmap1VqyCPHOqpIHdmAt9TS6GCtC6QO2r0thP2YQCv+75/t3T3E8AL
	c2Juj+h6EV4ErJYMukxYG4gC+92ugTLiQB+YuILBaP3cxpqc0oSoq5t0AC24GEwV
	mMa7IkbvqvCjKJvvENRZyKpey8H9fKrTfYAIgSg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:DmvwSPjPG/q01+Ntyv/LqI1UPOt+5qTU4YFEDrODD08=:3FCdVVwlu+vXSqx9781xvS9VCyvJ956Ex0+Ywhre9vc=;
X-ME-Sender: <xms:G-8ha65hDs8GK4YDuMx8LH671kHaSAxOjwO54WQfo4-Vw45XdQTNtA>
    <xme:G-8ha-u-2OBukIg3lkWcjrAuXth3tAn4QifC3KEs6Dgv45A15azaa8DWrN640cRJa
    pAJEzLuNPdY0aKs98zbn2WmQJMtzaVhdevU5bLpZxZ7FF1_Qig6IlE>
X-ME-Proxy-Cause: dmFkZTEFTs2OwHyqJFWN8eF8xSS7OP0jco9yN65Af54QrGfM1A3gHx9zc4HD2lnRWf2aWq
    EGi6fyz2vuGytDwFCdnOkDZ1Ph5+8Ipjox0icaj37jQW1TUfKZV7WVPsShPQrioOCJi9jR
    xvmTDEdkT7neXco7bwGaqGuejC8qEeGaTHf918fCsZKJbjACc8TYBSRyPhH7Ou3wUc+zWo
    tW9xmDjwgptSpWNkMjDkcJd2Sm1m5GEfNrbl6LfZ3HFuKfOaP2B6comTBmQYsPGFV6D0m7
    iY9rO4tCpAHuvnLlDeeGRUWrRCDlntqyQDs5Vzb613pTL89e60WLbK6gCCk9GImmFmTQKZ
    8S7rLUT/ojNvw0rfCtquHowfNtmjMngW+ksleLPX0pno7hyNEz12sjUa1ilPGHgk0pXABa
    2VSqXtWLTq6GjX6Mt4gryfjP1+A3lIuEBYim0hnVElsqNx5T8pwTGq/2VidMQGreOSOe/m
    HFzRTF12PZCI1Bps7yOF/pNOf0C/f20CW3dzQmYu4thbffltjwBeaxgPs97SCRiU6j1tl7
    2mc24Etk/7kB7tLDUVP+/006jK9s/YqK5npO8IkF7ZCBoPY1IKcE6p1olS5/yV+Nhby1Dn
    YiUJb2RvxRuSqHQGyXBHNOZmR5D3RcGqOK5rdMmi3SGnmkXVyrc3PEuMyl1g
X-ME-Proxy: <xmx:G-8hazPfDs5WndwO88HJBRZaWuk7al0kf3Up_3XOCrrf23VboVGzGw>
    <xmx:G-8ha3_4yYohUJnOeKvziSqwbBJQrRibheGeXzLKJ21JVwSCCmVfyw>
    <xmx:G-8ha452k-wr255RiAIdUPXsZgKiDDXbFDWk6h1y0pbeHs0-EGx2og>
    <xmx:G-8ha14M7YZyFU--2U3Nc48GgaUazShUkNOcQVLK0-hOJ7kRhVTbZg>
    <xmx:HO8ha4vt1tZIDqUrSbjl-N4kCjZ0Daq-qTii81i054zkECRM8w1QSjcm>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 41A8A1FC0092; Tue, 15 Dec 2026 20:53:31 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A6_RKqotQpIV
Date: Tue, 15 Dec 2026 17:53:31 -0800
From: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
To: "Johannes Sixt" <j6t@kdbg.org>, git@vger.kernel.org
Cc: "Junio C Hamano" <gitster@pobox.com>,
 "Birger Skogeng Pedersen" <birger.sp@gmail.com>,
 "Pratyush Yadav" <me@yadavpratyush.com>,
 "Marc Branchaud" <marcnarc@xiplink.com>, "Patrick Steinhardt" <ps@pks.im>,
 "Derrick Stolee" <stolee@gmail.com>
Message-Id: <149c4770-c664-49a2-abf2-fcfc714d36b0@app.fastmail.com>
In-Reply-To: <dbbe83ac-42b3-43f8-8a9f-d873cacbb12e@kdbg.org>
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
 <e9382edc-4217-423b-b0ed-a3a9235459ce@slotsi03m44>
 <dbbe83ac-42b3-43f8-8a9f-d873cacbb12e@kdbg.org>
Subject: Re: [PATCH v2 1/3] git-gui: run auto maintenance on commit
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 14, 2026, at 5:37 AM, Johannes Sixt wrote:
> Am 11.12.26 um 22:50 schrieb Wolfgang Faust:
>> This implements the same behavior as seen in builtin/commit.c:
>> run auto maintenance between rerere and the post-commit hook.
>
> OK.
>
>> 
>> Signed-off-by: Wolfgang Faust <contrib-git@wolfgangfaust.com>
>> ---
>>  git-gui/lib/commit.tcl | 31 +++++++++++++++++++++++++++++++
>>  1 file changed, 31 insertions(+)
>> 
>> diff --git a/git-gui/lib/commit.tcl b/git-gui/lib/commit.tcl
>> index 89eb8c7b73..2fb39e5996 100644
>> --- a/git-gui/lib/commit.tcl
>> +++ b/git-gui/lib/commit.tcl
>> @@ -362,6 +362,24 @@ A good commit message has the following format:
>>  		[list commit_committree $fd_wt $curHEAD $msg_p]
>>  }
>>  
>> +proc prepare_auto_maintenance {} {
>> +	global repo_config
>> +
>> +	# Mirror prepare_auto_maintenance() in run-command.c
>> +	if {[info exists repo_config(maintenance.auto)]} {
>> +		if {[is_config_false maintenance.auto]} {
>> +			return [list]
>> +		}
>> +	} elseif {[info exists repo_config(gc.auto)]} {
>> +		if {![catch {git config --type=int --get gc.auto} threshold]
>> +			&& $threshold <= 0} {
>
> I would have prefered to not call an external process here. We only want
> to know whether the value is positive or not. That should be doable with
> a regular expression or a glob (that takes into account a potential
> scaling suffix).

I went with shelling out because recreating repo_config_get_int seemed
like a lot of work. But I guess ^(-[0-9]+|\+?0+)[kKmMgG]?$ would cover
the cases that users are likely to have in practice? (I notice that the
git and git-gui config parsers already diverge in a number of other
unlikely scenarios as well.)

>> +			return [list]
>
> [list] is just the empty string {}. Since the caller checks the return
> value for {} and not [list], I think we can just use the literal {} in
> these two return statements.

Thank you, I'm still learning Tcl and got mixed up here.

>> +	return [list $::_git maintenance run --auto --quiet --detach]
>
> git maintenance was introduced in git 2.29, but we already require 2.36.

TIL that git-gui's minimum git version is not simply the version of git
it ships with; good to know.

> So we are good. However, --detach is only available since 2.47. But see
> below.
>
>> +		if {$maint ne {}} {
>> +			catch {safe_exec_bg $maint}
>
> Why should we run the command in the background *and* use --detach? `git
> maintenance --detach` still runs all tasks in the foregrond on Windows
> because --detach is implemented in terms of daemonize(), that is an
> always-failing no-op on Windows. Therefore, we need safe_exec_bg here,
> and if we drop --detach from the command, we can also avoid a version trap.

I noticed that Windows wouldn't detach, and fixed that by adding _bg
without fully thinking it through. Removing --detach means that it will
still detach unless `maintenance.autoDetach` is false. I *think* this
is fine, but I'm not sure if there's some subtlety I'm missing.

Based on all of the above, I think the below update covers everything?
Let me know if there is anything I should change, or if I should
prepare a new patch series.

Thanks,
Wolf

---
diff --git a/git-gui/lib/commit.tcl b/git-gui/lib/commit.tcl
index 2fb39e5996..84eb0fd528 100644
--- a/git-gui/lib/commit.tcl
+++ b/git-gui/lib/commit.tcl
@@ -368,16 +368,16 @@ proc prepare_auto_maintenance {} {
        # Mirror prepare_auto_maintenance() in run-command.c
        if {[info exists repo_config(maintenance.auto)]} {
                if {[is_config_false maintenance.auto]} {
-                       return [list]
+                       return {}
                }
        } elseif {[info exists repo_config(gc.auto)]} {
-               if {![catch {git config --type=int --get gc.auto} threshold]
-                       && $threshold <= 0} {
-                       return [list]
+               if {[regexp {^(-[0-9]+|\+?0+)[kKmMgG]?$} $repo_config(gc.auto)]} {
+                       # negative value, or zero; disable auto maintenance
+                       return {}
                }
        }
 
-       return [list $::_git maintenance run --auto --quiet --detach]
+       return [list $::_git maintenance run --auto --quiet]
 }
 
 proc commit_committree {fd_wt curHEAD msg_p} {
