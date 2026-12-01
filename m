Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120752;
	b=HHZcodCIBfasxgoMoyi40iIlAGdprl6FhT8KT/swx7frVb3mA03fqJWGYFTapxNg3Ff3
	 jNhDUIJWQbYZHGEe4oHluFxEHtlMmJYVNoxGcwuIK7dCZ0wEy3Ay6FmeEKyOlCQfbkOiU
	 FeQzjwR3TnW8fWJyjrWqR6hugG0Y0H3c1ordVGDtlR7fBAU49cdoVvi99DTLqgF/kDoGx
	 3rtBdrWLBskmdgJlO/FsoUV7TZwmTCmaEIyW4hb1N7HxHwrlQNLyXNloyF0DPFB/3lHVl
	 UnrpcUMGk+M0lbMjn55IdGMTKsYgmHJRxtoplR/FC6hRFxpJxViJtdqVeV38MrsDG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120752;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=U5JBUeHw/167b5S32y6vZ1En4Jzmh8KyR48k5g0FILY=;
	b=SrRG/jB6BKETT9JyFZA5uzlnmHBWfjV1fgUSViJZ3kM6DC3A1kZpL2u8sPR3CkPJLBAV
	 eM657Hy7/PJ77oblQ5ndNb//8UkHuY7Mhsu2kF7BibU51ROlANZqC5U4FxRJ3/wO7RqN9
	 FuBJPj6zgiupYQl5pvcFSquoI876oL1jUoGkZuO803qvSIk5+s3Ch/DKvo2Xblbobpc+v
	 VWc+fKEPhYVUQdpoNgauEibrjclLW48v6aowz7n1nlN/V8BN2gP05vdTS0lOO6aqrEWGF
	 yuRF49R5cH4XYORYkyEIynI10r7Sc3TI39foFXuS6A/3aTkDVg38xkPdoEm+nj9vDzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=BZc+kzFL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=SoUy1QDP;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FE6606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 10:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00FE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=BZc+kzFL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=SoUy1QDP
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C963E14005A4
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 05:25:50 -0500 (EST)
Received: from ams-imap-15 ([10.64.2.35])
  by ams-compute-01.internal (MEProxy); Tue, 01 Dec 2026 05:25:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796120749;
	 x=1796207149; bh=U5JBUeHw/167b5S32y6vZ1En4Jzmh8KyR48k5g0FILY=; b=
	BZc+kzFLv3D/2qWS7kMd1+1Z684Rw9OEp9JosrGdm0yITZCp5+0tjU1Ry9IWA+6f
	pLfpLnczgaG71B/m+kWXei7sNSfv8kDi6vTo16JMZPYYBnoEh7CFggY+xuo4m/eH
	3sNHmLIcICPdm9P0XaJhUn/uwXgIRPULztansfnM/HmvPXVsMNM/DYWKG9AUO+ZW
	cmR/CGNBm0WFRw7dq2m+sydvOdcWOo/taHcaAxcDmYoDFdH+e2K+g/2+VM35uh+q
	j2PYsNZNnyITYOBEi/CAUCj7LARmHR1JjDCms9hcr/K+s2dX6evyQKMNvAfoMc9/
	KJrSk9a9yLKXVJQb/gAiow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796120749; x=
	1796207149; bh=U5JBUeHw/167b5S32y6vZ1En4Jzmh8KyR48k5g0FILY=; b=S
	oUy1QDPwgbWovQ8AokyOzpluKpqLcTJJVFZ9MeiANCpuirh1i0ErmSP3Sqal8cGJ
	VaW7JJz0IIB7RzdtoMskleAHUGDg2IBk9o9n52lW1GCReMRRDb5XLr5nSBhBpdBy
	S03sUDGXq3q0eHxQIicMo/w/Zfw6Q0zReNyHpvqqIW5fjX70hnmP2hzPWOO5MvKQ
	BY0vnciqc4fBzx+GqOXK5D4pg8tikxJYGd4hcvLPt0xz0ZtyOtzYegA79zYlmMYx
	lbI4s30VQJmaoPkEdQFbsuxOvnQMldKP+umDALu48VaaUiPHMoGi9AGkrq2wX5K/
	UwfJwiwddEjljoM+H3yPQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796120749; d=fastmail.com;
	mf=PGtyaXN0b2ZmZXJoYXVnc2Jha2tAZmFzdG1haWwuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:YOSDSEZrdN7igB75p5QmvEYSvdE6iIk5rJS86rfqIa3cSS6
	hQgNwSB0wkrlUKgjdfLCuUHTmgL076n3kHpUaCRpqxUsVJMxCyDRlSSnAh7HH2ZJ
	buZCgbhIdh/iQOEMV+2I0TW2oBFQsgwNbLDgNMfFS8DRXujl9HiKmi1+HH3gyYOT
	g44bo0r4dqrmbyBSRfKmqG5o9GyLKCn4IVvYaBU4KHtDehPdLJddaDBgWd+b58ZQ
	cX+ryo9NG+3i6lMTXqkVvBpO+xfg0mjQUkx2iYrXNMRypJQDMFeNSvHaqjCW1rAi
	RHaQWyx/FUWUSgyunarFXVsPD3hB22B+ixLCPLA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:rfbANLNY7Y4PQuG4Njj/J/+vJjnhhC6fxEsjKrjHIY4=:7f3vwpMqtzfhnTLYVC70JJgpB+IpOrbIejCokTIGKHk=;
X-ME-Sender: <xms:q6AOa_i2xLQaCvw9MBcbAvs4wC1wjeuRS7K8vZhpcCu-ljkDU6bt9Co>
    <xme:q6AOa22LU0zU9ltu2QwOtdt7ywXN0O_UMlTxubDJddVucLwqqAKkdCHSEMb3PBV30
    pARxCyxcUzQXSt2CFZL-T22k8GUlrTW3WVBofQhajbhQqR5fNWwI8A>
X-ME-Proxy-Cause: dmFkZTEXcTVg7ztk+hqmASoMHAvwO+0VqbNZltQE51+SVdD/JL883DQvE96G2IhZ3+Rg4Q
    EqjJRiDFu0XrUopCPm2cQwZEn2LPT7m5sO5mREbkI+fS5NQrsk9z4GNjMM0f9rrh579Q3J
    ltIBpUX+dNEm94NbIDRofwzxPktpb0F7Xlej9QlMUs3aF+CtmqgKo286iaguUW9b4ow/CN
    ZrPSO0GzcZVWgzOgRifw2ZaWqFLUGQVsPcNYJ29zENA/guS9gG4r7CY3/VDOaZDI8IGxmV
    9dsW61eFrg8UA51cVrQCQQodnh7AK5kGajIW6yrnBv+PhLQ+3yc5frNw+IBKUQw8INmJoi
    peR9+aJuaXX9uOs9dzhbf9RhmD7NMimOS2lOyGEv7em/0DVyIjXvT+cTYBMhqfctll/lLJ
    7Lvhp6kswWBNb4J4wERtfo/fM559ScOJWZgxADhCV8gZwzTGrEYur3edT6ongkxZ8ZrJOg
    sOwxqsVcBjo9PbEf4SkpYCIztm8riPYs0pOohFZtSxtq28KIhR5491XXgJdVE6a7fZBXWd
    lIaKezwLBC9Qu/DV0Bwi8wAYQlSvPmLmv5Fjsaq/OE2+yDx+sQyne82/0jVpIfKltjQccu
    kBmp7NzDZptEb6aTq65KpgBu2P8+b0Xk0HL6wcsznjgVtH13pVQ5gaVKua1Q
X-ME-Proxy: <xmx:rKAOa49qHPizipVARE1nVjAUY4ZSu2nsaKSz95typc0wYI2R46B9jw>
    <xmx:rKAOa4dcdFKcc1kjHzbp5C528sgSmohe5ZcvRktACgU88-diBhb9uA>
    <xmx:rKAOaxErgm-JGetYazvwaWUNFtnwXgb6CkjW8kBbtF2xGXDizr8nNw>
    <xmx:rKAOa2cdW-n0t7L69SScDxCulQYI4h2Q1rjLqvZ_dYfNaSgBIRpqvg>
    <xmx:raAOa2fsAfcXc8IfWnGJxdouODbg4iW3hOejq4tc9GKDmn68BUSdivmQ>
Feedback-ID: i8b11424c:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B138422C009D; Tue,  1 Dec 2026 05:25:47 -0500 (EST)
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
X-ThreadId: ACf_4gHdHLcR
Date: Tue, 01 Dec 2026 11:25:27 +0100
From: "Kristoffer Haugsbakk" <kristofferhaugsbakk@fastmail.com>
To: "Thomas Bachem" <gitgitgadget@gmail.com>, git@vger.kernel.org
Cc: "Harald Nordgren" <haraldnordgren@gmail.com>
Message-Id: <5079434a-d420-48bf-8b82-476f6c59fe2f@app.fastmail.com>
In-Reply-To: <pull.2425.v11.git.git.1795611175.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
 <pull.2425.v11.git.git.1795611175.gitgitgadget@gmail.com>
Subject: Re: [PATCH v11 0/5] branch: let --delete-merged find squash merged branches
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Nov 25, 2026, at 13:52, Harald Nordgren via GitGitGadget wrote:
> Branches merged on GitHub with "Squash and merge" or "Rebase and merge" are
> never deleted by git branch --delete-merged, because their tips are not
> reachable from the upstream. This adds git branch --delete-integrated
> <pattern>, which works like --delete-merged and also deletes such a branch
> when some upstream commit contains all of its changes. It names that commit
> in the output:
>
> Deleted branch topic (was 1a2b3c4, landed as 9f8e7d6).
>
>
> Changes in v11:
>
>  * --dry-run with an operation that does not delete branches now names that
>    operation in its error, for example --dry-run is not supported for branch
>    renaming. It used to say --dry-run can only be used when deleting
>    branches.
>  * The --dry-run documentation says that other operations do not support it.
>[snip]

What did GGGadget do to the Cc list?
