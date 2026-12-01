Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.209.179.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135501;
	b=a2lgq1p7j7PVxxz85FrNDTe/KtFbJq4+xTv3e71yY4L6qFBoeTDsTltN2cZQMsD4T6un
	 3uXU6TDrwWoNC0NFKjntyDVyFrzTstzH8OrveXnRjm7rigEzxRoDPooC8UHq0lQ/iYJdq
	 jMfwOj2EYUnmYJ9o+PJ5Axk91FGXHsX4ZaujeoSO2ztlp/IlpY4aRSHyNyaOBqP15owow
	 5jbujEMNJKvHF3nI+NulB7u1vDz/v9UQcgALUKffOVDgdy8Gis7YjJl3IV4pcanp8qv9S
	 8tB+akcYD/0ucXKf5mVH22XyNZL9+DwNU+3aSFrBknWoAcObHvfbhMohraMPkiHwVhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135501;
	h=DMARC-Filter:X-Virus-Scanned:X-Amavis-Alert:Received:Reply-To:From:
	 To:Subject:Date:Organization:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:Content-Language:Thread-Index:
	 x-ms-exchange-organization-originalclientipaddress:
	 x-ms-exchange-organization-originalserveripaddress:
	 x-ms-exchange-organization-wascl-properties:X-Antivirus:
	 X-Antivirus-Status;
	bh=rM4QtjqB9h5T5nXfrg0IbYA/f/39eC9ZXIbHmbWjvaI=;
	b=URscRAD/o2w8WMkPKSeJMW31DimkKqDdM9TwsQsPwDs+SUhqSD8NSyt665bpH4HV99NO
	 jYTOsYK+0rXNrHGq24cC+OX5KsIJsAB6qqDwu09GDAl8SrfFNwu6BBfMNJLCKXIL/KxvC
	 jJ3jStQpMiKVchbhCPPyQJOczcdRAoxrRByCQaLo78gJkZ/FpoIJ/xfIoiiwUrX8U6/nc
	 sFPMRVF8LIPrPsKwFy2hAc/N7LRKHgOcPGlyhj0js+F22OOcobyzHomzHd2ckByCR/2Q5
	 meUF2RsTJE3KhtaDjiACQD1rXwDYBH0P1hRDnYBalDMJd1A1vaV/am+4STLxs3R4OoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexbridge.com;
	spf=pass smtp.mailfrom=nexbridge.com;
	arc=none smtp.remote-ip=185.209.179.11
Received: from secure.elehost.com (secure.elehost.com [185.209.179.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6BD606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 14:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexbridge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexbridge.com
X-Virus-Scanned: Debian amavisd-new at secure.elehost.com
X-Amavis-Alert: BAD HEADER SECTION, Header line longer than 998 characters:
	x-ms-exchange-organization-wascl-properties: X-ORI[...]
Received: from Mazikeen (pool-99-255-187-253.cpe.net.cable.rogers.com [99.255.187.253])
	(authenticated bits=0)
	by secure.elehost.com (8.15.2/8.15.2/Debian-22ubuntu3) with ESMTPSA id 6B1EVWbV2744705
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <git@vger.kernel.org>; Tue, 1 Dec 2026 14:31:32 GMT
Reply-To: <rsbecker@nexbridge.com>
From: <rsbecker@nexbridge.com>
To: <git@vger.kernel.org>
Subject: 2.98.0-rc0 Does not Build on NonStop x86
Date: Tue, 1 Dec 2026 09:31:26 -0500
Organization: Nexbridge Inc.
Message-ID: <059301dd81a0$a9109690$fb31c3b0$@nexbridge.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Content-Language: en-ca
Thread-Index: Ad2BoBMib6cIbw/bTf6y9QPvud1rcw==
x-ms-exchange-organization-originalclientipaddress: 2607:fea8:3f9b:a900:e964:d364:b694:b9ba
x-ms-exchange-organization-originalserveripaddress: 2603:10b6:208:ab::32
x-ms-exchange-organization-wascl-properties: X-ORIGINATING-IPV628655b51-e21e-4007-f0d4-05a24782cc192607:fea8:3f9b:a900:e964:d364:b694:b9bab6878c88-1dfb-4b97-a3a3-c89406dad6feX-TR28655b51-e21e-4007-f0d4-05a24782cc191b6878c88-1dfb-4b97-a3a3-c89406dad6feX-TS28655b51-e21e-4007-f0d4-05a24782cc195b6878c88-1dfb-4b97-a3a3-c89406dad6feX-LG28655b51-e21e-4007-f0d4-05a24782cc19ENb6878c88-1dfb-4b97-a3a3-c89406dad6feX-MI28655b51-e21e-4007-f0d4-05a24782cc194c41b11e-50dc-4145-9eb4-83a18a80a164b6878c88-1dfb-4b97-a3a3-c89406dad6feX-LN28655b51-e21e-4007-f0d4-05a24782cc19randall_s_becker@hotmail.comb6878c88-1dfb-4b97-a3a3-c89406dad6feX-UC28655b51-e21e-4007-f0d4-05a24782cc190b6878c88-1dfb-4b97-a3a3-c89406dad6feX-GL28655b51-e21e-4007-f0d4-05a24782cc19USb6878c88-1dfb-4b97-a3a3-c89406dad6feX-PC28655b51-e21e-4007-f0d4-05a24782cc195b6878c88-1dfb-4b97-a3a3-c89406dad6feX-TW28655b51-e21e-4007-f0d4-05a24782cc190b6878c88-1dfb-4b97-a3a3-c89406dad6feX-FC28655b51-e21e-4007-f0d4-05a24782cc191b6878c88-1dfb-4b9!
 7-a3a3-c89406dad6feX-CRD28655b51-e21e-4007-f0d4-05a24782
	cc192006-11-04 19:21:35Zb6878c88-1dfb-4b97-a3a3-c89406dad6feX-RD28655b51-e21e-4007-f0d4-05a24782cc191970-01-01 00:00:00Zb6878c88-1dfb-4b97-a3a3-c89406dad6feX-WLSPTrainingID28655b51-e21e-4007-f0d4-05a24782cc190b6878c88-1dfb-4b97-a3a3-c89406dad6feX-PUID28655b51-e21e-4007-f0d4-05a24782cc19402562902766661b6878c88-1dfb-4b97-a3a3-c89406dad6feX-UT28655b51-e21e-4007-f0d4-05a24782cc191b6878c88-1dfb-4b97-a3a3-c89406dad6feX-IPO28655b51-e21e-4007-f0d4-05a24782cc190b6878c88-1dfb-4b97-a3a3-c89406dad6feX-IPB28655b51-e21e-4007-f0d4-05a24782cc194b6878c88-1dfb-4b97-a3a3-c89406dad6feX-IPS28655b51-e21e-4007-f0d4-05a24782cc190b6878c88-1dfb-4b97-a3a3-c89406dad6feX-TC28655b51-e21e-4007-f0d4-05a24782cc190b6878c88-1dfb-4b97-a3a3-c89406dad6feX-TWPX10028655b51-e21e-4007-f0d4-05a24782cc190b6878c88-1dfb-4b97-a3a3-c89406dad6feX-FCPX10028655b51-e21e-4007-f0d4-05a24782cc1910000b6878c88-1dfb-4b97-a3a3-c89406dad6feX-UWT28655b51-e21e-4007-f0d4-05a24782cc190b6878c88-1dfb-4b97-a3a3-c89406dad6feX-Originating-IP!
 28655b51-e21
	e-4007-f0d4-05a24782cc192607:fea8:3f9b:a900:e964:d364:b694:b9bab6878c88-1dfb-4b97-a3a3-c89406dad6feX-Rcpt-Count28655b51-e21e-4007-f0d4-05a24782cc191b6878c88-1dfb-4b97-a3a3-c89406dad6feX-Message-Type28655b51-e21e-4007-f0d4-05a24782cc19HUB-EXOb6878c88-1dfb-4b97-a3a3-c89406dad6feX-WomsAsPrimary28655b51-e21e-4007-f0d4-05a24782cc190b6878c88-1dfb-4b97-a3a3-c89406dad6feGEOLOCALE28655b51-e21e-4007-f0d4-05a24782cc19USb6878c88-1dfb-4b97-a3a3-c89406dad6feREJECTSCL28655b51-e21e-4007-f0d4-05a24782cc197b6878c88-1dfb-4b97-a3a3-c89406dad6feREJECTPOLICY28655b51-e21e-4007-f0d4-05a24782cc191b6878c88-1dfb-4b97-a3a3-c89406dad6feISPROTOCOLCLIENT28655b51-e21e-4007-f0d4-05a24782cc191b6878c88-1dfb-4b97-a3a3-c89406dad6feV28655b51-e21e-4007-f0d4-05a24782cc192.1b6878c88-1dfb-4b97-a3a3-c89406dad6feWomsAction28655b51-e21e-4007-f0d4-05a24782cc19NoSpamb6878c88-1dfb-4b97-a3a3-c89406dad6feX-SendOnlyContactsCount28655b51-e21e-4007-f0d4-05a24782cc198b6878c88-1dfb-4b97-a3a3-c89406dad6feX-ContactsSentMsgCountSt!
 dDev28655b51
	-e21e-4007-f0d4-05a24782cc198009b6878c88-1dfb-4b97-a3a3-c89406dad6feX-ReadMsgCount28655b51-e21e-4007-f0d4-05a24782cc192620b6878c88-1dfb-4b97-a3a3-c89406dad6feUSERINFO28655b51-e21e-4007-f0d4-05a24782cc19256b6878c88-1dfb-4b97-a3a3-c89406dad6feApplyCD28655b51-e21e-4007-f0d4-05a24782cc191b6878c88-1dfb-4b97-a3a3-c89406dad6feWS28655b51-e21e-4007-f0d4-05a24782cc195b6878c88-1dfb-4b97-a3a3-c89406dad6feX-OlcToOlc28655b51-e21e-4007-f0d4-05a24782cc190b6878c88-1dfb-4b97-a3a3-c89406dad6feX-AddSL28655b51-e21e-4007-f0d4-05a24782cc19false
X-Antivirus: Norton (VPS 261130-2, 11/30/2026), Outbound message
X-Antivirus-Status: Clean

The built for 2.98.0-rc0 fails immediately on NonStop. This appears to =
be a
portability issue.

/usr/coreutils/bin/bash t/unit-tests/generate-clar-decls.sh
"t/unit-tests/clar-decls.h" t/unit-tests/u-ctype.c t/unit-tests/u-dir.c
t/unit-tests/u-example-decorate.c t/unit-tests/u-hash.c
t/unit-tests/u-hashmap.c t/unit-tests/u-list-objects-filter-options.c
t/unit-tests/u-mem-pool.c t/unit-tests/u-odb-inmemory.c
t/unit-tests/u-oid-array.c t/unit-tests/u-oidmap.c =
t/unit-tests/u-oidtree.c
t/unit-tests/u-prio-queue.c t/unit-tests/u-reftable-basics.c
t/unit-tests/u-reftable-block.c t/unit-tests/u-reftable-merged.c
t/unit-tests/u-reftable-pq.c t/unit-tests/u-reftable-readwrite.c
t/unit-tests/u-reftable-stack.c t/unit-tests/u-reftable-table.c
t/unit-tests/u-reftable-tree.c t/unit-tests/u-strbuf.c
t/unit-tests/u-strcmp-offset.c t/unit-tests/u-string-list.c
t/unit-tests/u-strvec.c t/unit-tests/u-trailer.c
t/unit-tests/u-urlmatch-normalization.c t/unit-tests/u-utf8-width.c
/usr/coreutils/bin/bash t/unit-tests/generate-clar-suites.sh
t/unit-tests/clar-decls.h t/unit-tests/clar.suite

cc -c99 -o tools/precompiled.h.gch -c=A0=A0=A0=A0 -g -O2 =
-D_LARGEFILE64_SOURCE=3D1
-D_FILE_OFFSET_BITS=3D64 -Winline -I/usr/local-ssl3.5/include
-I/usr/coreutils/include -I/usr/tandem/xml/T0625L01_AAE/include=A0 -I.
-DGIT_HOST_CPU=3D"\"NSV\"" -DCURL_STATICLIB -I/usr/local/include
-DUSE_CURL_FOR_IMAP_SEND -DNO_D_TYPE_IN_DIRENT =
-DNO_ST_BLOCKS_IN_STRUCT_STAT
-DNO_NSEC -DNO_GETTEXT -DNO_SYS_SELECT_H -DNO_POLL_H -DNO_SYS_POLL_H
-DOLD_ICONV -DSHA1_DC -DSHA1DC_NO_STANDARD_INCLUDES
-DSHA1DC_INIT_SAFE_HASH_DEFAULT=3D0
-DSHA1DC_CUSTOM_INCLUDE_SHA1_C=3D"\"git-compat-util.h\""
-DSHA1DC_CUSTOM_INCLUDE_UBC_CHECK_C=3D"\"git-compat-util.h\"" =
-DSHA256_BLK
-DNO_PTHREADS -DHAVE_LIBCHARSET_H -DHAVE_STRINGS_H -DHAVE_DEV_TTY
-DHAVE_OPENSSL_CSPRNG=A0 -DSA_RESTART=3D0 -DHAVE_STRING_H=3D1
-DFREAD_READS_DIRECTORIES -DNO_POLL -Icompat/poll -DNO_STRCASESTR
-DNO_STRLCPY -DNO_SETENV -DNO_MKDTEMP -DNO_UNSETENV -DNO_MMAP -DNO_PREAD
-DNO_WRITEV -DNO_INTPTR_T -DNO_HSTRERROR -DNO_MEMMEM -Icompat/regex
-DSHELL_PATH=3D'"/usr/coreutils/bin/bash"' tools/precompiled.h
c99: error: Invalid input file extension"tools/precompiled.h".
Makefile:2947: recipe for target 'tools/precompiled.h.gch' failed

Help requested.

Randall

--
Brief whoami: NonStop&UNIX developer since approximately
UNIX(421664400)
NonStop(211288444200000000)
-- In real life, I talk too much.



