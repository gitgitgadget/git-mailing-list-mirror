Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525165;
	b=ZYZYPmJbR9JOgXkN+XmzXc0kb3RmwrhEUG6Eq45D3YIktRkBlge6Bf3pI3V653tcGD9+
	 IAf1+OT46iScP/Z/dMpm/CLGXcFeG8fGXPbS6bM/i1H8Pcj/HHg66FljECDxqu049294i
	 gbIp3EJJg6jg+vmHVLTy+fgSB+B6Zi6n0vn1BCEHe37R4XPDpUzcE29st5RJVrv5XrPCx
	 +889Y9JLsLR7B+564YGqmt8uulDqdUykP6M37Crr6CaJb6Tz8VIxhV4uOTB+v6o5tMUq1
	 UgQ0iXt8auaKdPENx+bkkyCDBpzUMjDMNDwgeAqdjTiIp01zrD1UbtUwekz6BV5BPYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525165;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MIME-Autoconverted;
	bh=zi8QpFhjazw5bzKm0LbETpToc7bq4LahadwvWVQDFCc=;
	b=A2EH6EEiEamk8jVBwDL9KVvhA953rlthxoMf4Z1Mn1rbKfuszKuijRkQErJP7pqOdY47
	 8TOtXGDp4p2iLGQKaaPUIwnPcO1VFge1EE+FenluBkL4sBVlXOsWbKn7LO7VakjG1pwsY
	 gNDcR+PGDe3ASCzxKxxfR1v6RyDIFdj0kjBUwAjRVZxieRKQe9QCCwsUd8kb+8w1FE8vI
	 DsGY15YjCcY7E6nW/4pWjCAx+nGi+3qL7G9luOG25Z1rez5yeMelyIV1XFuIXJXiFwbmg
	 pj+MrhiXcmBvelDgcG25K1nA8IXhYtnMXn66f/DLTBFXeFssPwzA9X81UXIckIU1TLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=malon.dev;
	spf=pass smtp.mailfrom=malon.dev;
	dkim=pass header.d=malon.dev header.i=@malon.dev header.a=rsa-sha256 header.s=purelymail3 header.b="LWFiCdJ/";
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=qLR2oxnD;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22747606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 16:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22747606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=malon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=malon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=malon.dev header.i=@malon.dev header.a=rsa-sha256 header.s=purelymail3 header.b=LWFiCdJ/;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=qLR2oxnD
DKIM-Signature: a=rsa-sha256; b=LWFiCdJ/ASrUZtgaTH2BQCl8Hfj00QDT7HLWd99xPjzmUIk6w4+be7nRJGiGJVGITTz9ScLDCaz1pO2YZR+lpH9T6iJd37ocSwtqirIF6rOhy1BvmzpXTLAAmR1dDHHOUS0PJ9MvXFqLiYbS/NbiFigkOrzfsMpMJp+l9PPkTeG41tSmxEph4L+NspjczYFCSvOkTasIv0+/F1V7VBXuy5Ej/3WHzJ+vhl+TEmIANowJSWWLstOiaVHx5awn0gszwgSgXuA7RmcqEGPzMUXHHsAre3C33Iz5AYkiWM5ipV7o7M8i2IrxmRQOt3U92T/QV/ie5vd1cpbvNw4p1nxiLg==; s=purelymail3; d=malon.dev; v=1; bh=0Looe4v2XDwnGZp8xJyVwOCdjwL/Zphg9byygICI+Mg=; h=Received:Message-ID:Date:Subject:To:From;
DKIM-Signature: a=rsa-sha256; b=qLR2oxnD0F9qQdOIFJfrslirjPAWBYxnJyF/ZYlavZ9l8sZrpLCqUJ7kfCFfi+g2RBWWwrvm6lqC+a9pfPdjVMPT2vXy6iq1zUX5vkAPDAEsHCnD0LaG5qIhGvptxZhdCuggYpdpbqccQBtFt+rAJjXg14qL1qA8Dqp+fv7drRTF+5dGxVmrPbvG2qQHIwZhxoRVBPKVih0GRfpNDPNTZfX5jbwef4ks15svqKuyx1alu0CwoMIq9pLRnS2DPXsletxn4AVlXzXMSL6Uq68W/SAYNgeNVtm96fx9Nko3G9gABrw7xHOSQoT4Tad7AHv9ds26vXDb35aR1xdgZ5GNQQ==; s=purelymail3; d=purelymail.com; v=1; bh=0Looe4v2XDwnGZp8xJyVwOCdjwL/Zphg9byygICI+Mg=; h=Feedback-ID:Received:Message-ID:Date:Subject:To:From;
Feedback-ID: 599969:32685:null:purelymail
X-Pm-Original-To: git@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1976869512;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 17 Dec 2026 16:32:41 +0000 (UTC)
Message-ID: <bcd4ce6a-701f-4435-9391-c2dbd7d960e4@malon.dev>
Date: Fri, 18 Dec 2026 00:32:35 +0800
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?Q?Re=3A_Google_Summer_of_Code_2026_project_enquiry_?=
 =?UTF-8?B?4oCTIEdpdA==?=
To: kartikeyporwal1106@gmail.com, git@vger.kernel.org
References: <CAGdiOZgyXy24EdM8upuDw920Q3=kiqqVXseyQzDuS7DiVXS6fA@mail.gmail.com>
Content-Language: en-US
From: Tian Yuchen <cat@malon.dev>
In-Reply-To: <CAGdiOZgyXy24EdM8upuDw920Q3=kiqqVXseyQzDuS7DiVXS6fA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail

On 16/12/26 10:43 PM, kartikeyporwal1106@gmail.com wrote:
> Hello Git team,
> I am Kartikey Porwal, a student interested in contributing to Git
> through Google Summer of Code 2026.
> I am particularly interested in version control, dvcs, and I have been
> reviewing the technologies listed for your projects, including shell
> script, git, c language.
> I saw that your project ideas are available at Ideas.
> I will review the contributor guide at Guide and follow the
> contribution process described there.
> I noted that project discussions take place via Mailing list (Chat). I
> will use that channel for project-specific questions.
> If you have a project that would be a good fit for a new contributor,
> I would appreciate any advice on an initial issue or preparation task.
> I understand that participation and selection follow the official GSoC
> process.
> Thank you for your time.
> Best regards,
> Kartikey Porwal
> Integrated B.Tech=E2=80=93M.Tech, Computer Science and Engineering (Cyber=
 Security)
> National Forensic Science University

Hi Kartikey,

If you want to participate in GSoC, it's important to read through this=20
page!

     https://git.github.io/

More specifically, why not try working on a Microproject?

   https://git.github.io/SoC-2026-Microprojects/

They=E2=80=99re relatively simple and straightforward, and also a great way=
 to=20
get a feel for how the Git community works.

Have fun!
Regards, yuchen
