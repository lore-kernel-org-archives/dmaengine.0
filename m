Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194422;
	b=G/XvMGRQP2a4gqBbi9Hywo7WTphLr4LN8KOz1AQbpYZjPVkdyXl8bYi8btOCGIvNhK2i
	 LQog0fgSlE8HA/b/O4u/Or4by0xW52grQYWex1clMOZJIGDf3KPA8GA5E7I6owdxI8VaB
	 UQ9QOoOP80TK3tWsb3w4DAvN1hK/+qoHY8dsJd1uEuPWhvv01BKBJ7aolTv2vEVFxTvkm
	 RmIhfvxB/dR7TAFv+qzGmlEWPFwQffdvqjA40hYr+gup3taYLF5iweFcVJw1A9aXM2zkc
	 UUkLRKCObNpcMKVPIvJ1c7DN7XljDqBDeXaV/IiNSQ/QDMxrRA4QmNZ/cExoSkZNI1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ewiz8y4Xz5os8jzq9yRcEYutyLmlx3HK43qXY8vGanc=;
	b=blj7+TcJ6T8t3KEeAcPPk1meO9gU+LQQWpVT0tOE5UYdVKJCEOOTpXUd4XWQpY6eTOHN
	 7oeGobTX4pQ7rvI6VOc8f+wB8H2CEDhUjsafY9wi7EODTs9gD0wxO1jxm4mXxKQrZ5sJ8
	 zzjrhgDumMyYhLpf7lbL69iAMky5Dwodbggb5Zw7Fan1uao60UG+1UvYgQizcgZb2vuKy
	 fVgCRJ/cdWaVlPUe9D//pcrE3kKpH8ITG86dJSLgRh07XSYgAhBqrjGA2pZYSo6pQLwQt
	 b7KeY2WUDlMZpMTDirSoihqak7ObI3OuyZ3fWcjD4kQOprc5kXHNbtH14x4hlLciNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0PbC0SI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBC9606A31D
	for <dmaengine@vger.kernel.org>; Sun, 13 Dec 2026 20:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0PbC0SI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F021D1F00936;
	Sun, 13 Dec 2026 20:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194422;
	bh=Ewiz8y4Xz5os8jzq9yRcEYutyLmlx3HK43qXY8vGanc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F0PbC0SI8L2zswA80mcBG+8lOTH7y1aIPDRxVSp0RfddTyS3FXR/K33ZMySQUPiVg
	 0L+IzavEr+8UD5b69fPtSBEYifj8WNY6AEZNurGfIAQQAxndC+TPlOz+t/uz7hFaKK
	 m7WYKlT/CgGRqtwkBylsx5KyCcsaaosStNTw+Aep803fGWhbdEzT0bFcf57Fk54nOx
	 7G8OXSxqfcLTRfHqJR86z++VGHODVpJ/EJ0fBjzJVa4xCh7gOrEErzOG60I2jtztSF
	 0+UH4S6wf1W1iqONpjMv14kHdxosZGWa6TW3+wCGonOjFfwl+C72/G/uTpcsrC3DSM
	 Le/FIbrDIwuJw==
Message-ID: <sashiko-outbox-267229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Documentation: dmaengine: remove needless dots
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manuel Ebner" <manuelebnerli@mailbox.org>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261213203538.2756857-2-manuelebnerli@mailbox.org>
References: <20261213203538.2756857-2-manuelebnerli@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 20:40:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Documentation: dmaengine: wrong Fixes trailer citing
  179a214e9e98
--

commit 4913354033be28824a4d4ba51f3933b61bedc95c
Author: Manuel Ebner <manuelebnerli@mailbox.org>

> Documentation: dmaengine: remove needless dots
>
> Remove '...' three times.
>
> Fixes: 179a214e9e98 ("dmaengine: doc: ReSTize dmatest doc")
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>

[Severity: Low]
Should this Fixes: trailer be dropped?

Commit 179a214e9e98 ("dmaengine: doc: ReSTize dmatest doc") only moved and
converted existing text; the leading "..." ellipses came from a310d037b8d0
("dmatest: restore ability to start test at module load and init") and
2d88ce76eb98 ("dmatest: add a 'wait' parameter").

Since "...or::" is valid reST prose rather than a syntax bug, removing these
ellipses is a cosmetic documentation cleanup rather than a bug fix, so a
Fixes: tag is unnecessary and may trigger unwanted stable backports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213203538.2756=
857-2-manuelebnerli@mailbox.org?part=3D1
