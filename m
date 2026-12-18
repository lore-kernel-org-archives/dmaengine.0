Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562849;
	b=z5EJpU2qfDYRTHaNwfixLJCAHxVeeyBQ63vvhzRunV9oujQsiqb5f+IndXQ8zaT4JV+v
	 Y1q9DbvoPl7xczCa3Pw/v0owF97acsONG0sMUr8xxrmZM8pKZwWQkkS1M8gyHI37jgEJy
	 HI2dgLtepjqPsN6Yh3ejykKNWqCiy9ltcTVDagpaWBgxL2BS2LrlqWyS/lyUGZ4X0AzJk
	 ljLCVbLKbSRDd356ceGvAWZ30EOssc+CJ96LyT2hNQN31FZ6VdTXLbpMp/eTIN2wUeLnM
	 4A9iPvDpOHHDLG8q/XkBV8aTzECdpyFRU7v8q7iK8wUtFbbVlAcuPTvQc00ru0ODLWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gHzqDA8os5FrB87ge5qM9ce5Uhf5ekI5ZVdkBQO2VwQ=;
	b=A35hVl4s/8s2vRTuASPxxnZjA7YGU+Faq2IIdHMzr8PesP09PexnO3yuRTYCDJ46pE6D
	 YYzK0Ujx4LXV+Wop98opoxgPr0Qy+OP9KlZVLFhQaEX6hQWreeIVf435bzCsf82IUgQle
	 59+KqMLx8hfTGZ0nt6IVNU02/yVrLBA0nGPPNRdrEBpJdzF0YPxVFiORL4KtKcUdDBz3t
	 Zmr2f8G6EEbtwCeVHfcbYU94164v8I5VScYO6PedxM7gxzdFc+UJQKqG6zc3IuvKskHVy
	 x9qbepGeIICIxbeBbMAm/Ki3NIarDucJl1BBP+tpOmsE6FXEShifGU3VeooNpgPOXMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rivian.com;
	spf=pass smtp.mailfrom=rivian.com;
	dkim=pass header.d=rivian.com header.i=@rivian.com header.a=rsa-sha256 header.s=google header.b=cSoVek4P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DC6606A32C
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 03:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DC6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rivian.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rivian.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rivian.com header.i=@rivian.com header.a=rsa-sha256 header.s=google header.b=cSoVek4P
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso1264732a12.2
        for <dmaengine@vger.kernel.org>; Thu, 17 Dec 2026 19:00:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797562848; cv=none;
        d=google.com; s=arc-20260327;
        b=lOVF4FsPeXJKmeeJ1VZQ2Q5OMRP1fDPq10V/3zudG1B3/F8Og+rkyJ7yoDdBjfk26+
         YjpBnga1UunFFX75kI42FOOuMZL05+6/KOGnI5BnP5JDwO4gb2RnDX3E8q/Sw3CdquHN
         8XjnnItg2Hx4B0qGv5Rw7WGx2AAXlHqxt9O1ega/IZvP4OS85iboTIoR1582dQ1gNi2l
         Znk3lsiIp4clA+aLezPP/y0U9v2w4Hf+pV3zrI0qgbDe4UDRtv1LZHpv4CA5CnMoK9LT
         69iW20jIagEc9jJMCzZyj/8So0PUIEdYRzXmuW4FN87XgfD8/NAQjEEWGnAnKMiAGuNA
         riiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gHzqDA8os5FrB87ge5qM9ce5Uhf5ekI5ZVdkBQO2VwQ=;
        fh=rxIa3vstOz1ZFpX3K3qjcir9bQNd/opXCX7sCytiT6c=;
        b=RapRZyYSMav/jhEJ2ASNwLt66NXp9Fu8TPg+uDD02Ly+HQVpMIzHbkV5MyGbhgaDaq
         RUt3TvLk0maFYcbAL/YBudR0PpL/LSxEIqtaU+C2maZ6O1SPDS4MBS779pq6XW90/4qb
         GKMg7jNcP88UnYHlvU++LhVnhtm0+5y80LXwPcfMPRiZE8U2ExsRiPjSDo4h9APO0HNg
         JAg58yblNdQOqd7xCTu/40nPE2yRthOn1jT2WK/LhRJTOEN0/my3OHYJf+qthqjGOXqk
         eOrCHh4z7e1ZQ8rdHpzbQJQavss8vBJ531aKxYI9yvlIOH5zUzZ3vrfwjNyS3BRkcm+o
         ddiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rivian.com; s=google; t=1797562848; x=1798167648; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gHzqDA8os5FrB87ge5qM9ce5Uhf5ekI5ZVdkBQO2VwQ=;
        b=cSoVek4PiFLcDN2ldkKIszxuoBSTHz4ABzAMhjtRH3J+zbD2l8aSRujy7W34wlHhWy
         ZUbL35omcZyA/1tmE4bKGUaKiLAsWNvMYZXPcEtMQ0AYAVwxj0CiQtpDLxhbTTDHWaLk
         6HzAWoNclSgND7vFPjhbjAdO1Dx0igMu82oIBrP1kxlhgsZ1+8H67GnfNoWOreguXGRY
         2BfbwenRBASnZGmTcJ1+aUUogkgdN9a5Ri23OmzxOgmaQntZS3Vwx0LyhF4DkLV0KJxn
         kdIr5v2q8b10Fr9yM/pqGM/r1J9di4t+6VgtsQ1YoGGcF9isFWISoo0rR32SX+XHX9fH
         HmvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562848; x=1798167648;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gHzqDA8os5FrB87ge5qM9ce5Uhf5ekI5ZVdkBQO2VwQ=;
        b=l3tXmrOkMFiZD7ZTa2rM2bC/MOywyUJMKgUITIlVySgVLyEOmzDTbrciy+FOjFGR8E
         beriWtMQri+dRXmszJPvmdJ+CvGy/ujmcAZrJpD/RS3eI7Z84tGJhNiRYA1FH4URSJ+R
         smoG9OctaTwLl6IuC5AR20HeXn5FAwO0bpFFydH8+NW6ZVB20AMuR6696zO2LBHMJad/
         ebEz31sMpC94Dc8M2579JRAPtI67wxJ15V9+Xp704INcae05EoST85tlN4+o4+eL3w1i
         DNY9Sigt+SbjU1qta5s7o/D62zYAp7tL1JiNhfaBwvTuX/+fdKX8dphcq1zDbD/gNlrd
         q7ag==
X-Forwarded-Encrypted: i=1; AL+hErEIssCpSOFF+lKP/jFKokhzX1pMj2bmXpbenehTQFpTuqdTfCIBzk4GyqBnt1Mca/R4kSfuhOu5HSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc6UCyP4OXezzbIHpKZW6rCWi+jIAUXRcbIvzn5iE3zglOoFjW
	V5pCjWvM2xd0A2QKNTGYGNk+XaKJj99xwqtzGgYv0q3NBE0sAtXsruuXgp5B3hf7FOiTKsumBLn
	prSeVug8U6nHxyjrcw+S/OcD55NGBiV1J3HR4SJnUpclW9ZDTiXDARL3ArB6LoWrVK6WJaAiJN5
	3IQCVxBob21HHhzaQ1pkv5Qe5rKC13QA==
X-Gm-Gg: AZFdTZew0Fnz8Xp4kr/K0dfbAUwQ0KoXuTWOxmg0zaHlQdVSC+dmJ6O210bzFpo0TVk
	Aq+dJa3uRpwBbtjn0WurG6jpkNsiedbEF4ipBmHYrcDUhleXm0yAwVU6wxma11htl3lstRkGmLM
	KXYhMRek65STP/Zpp9+zyngsjMMjS9L77iY7kCxxpPQm+qYoZucazUAbhGxRmzthQUO78okR7kn
	ohWRUZSygvtCApbYwOy+8+u/yXaDJ2w1gQD3qqtvkTLOiTbZ1vr+YL3UiXauMFmNKXcW9benJqV
	oS7Eyn6jSI4siqOF4RXjcAuMcVWE1wg7xdS3bNdf3nYhwwKxEeiWT67xueZKA8x1qcG8zFGl1T7
	EOb0NncgOHU3bS3hHaTF/6L5Ij4U0J/5krJ5qUOGCGxRNyyinEGWU337ajmk=
X-Received: by 2002:a17:90b:4c49:b0:3b9:91be:b904 with SMTP id
 98e67ed59e1d1-3b991beca2emr438129a91.50.1797562848077; Thu, 17 Dec 2026
 19:00:48 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261006-dw-axi-fixes-v1-0-3b319e456d93@rivian.com> <awAUG_fO8eAkQq-c@parshuram>
In-Reply-To: <awAUG_fO8eAkQq-c@parshuram>
From: Roland Dreier <rolanddreier@rivian.com>
Date: Thu, 17 Dec 2026 19:00:37 -0800
X-Gm-Features: Aa3M54rPjJLVYXSHHF2ZtxLmkRgcx9gQrNrSEOtHqw7ISQgneVTBi8GWPC42lIs
Message-ID: <CAD1QhiTvR0+OdMT0uaCturu6ti+t_d4otOXG6yyg==bmAOM6XQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] dmaengine: dw-axi-dmac: Fix LLP search, error
 reporting, and error dump
To: Vinod Koul <vkoul@kernel.org>
Cc: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, Frank Li <Frank.Li@kernel.org>, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> This fails for me against current code, please rebase on dmaengine/next
> ~Vinod

OK, resent the rebased series with b4 (so I hope no annoying legal messages=
 ;))

--=20
*CONFIDENTIALITY NOTE:*=C2=A0This electronic message (including any attachm=
ents)=20
may contain information that is privileged, confidential, and proprietary.=
=20
If you are not the intended recipient, you are hereby notified that any=20
disclosure, copying, distribution, or use of the information contained=20
herein (including any reliance thereon) is strictly prohibited. If you=20
received this electronic message in error, please immediately reply to the=
=20
sender that you have received this communication and destroy the material=
=20
in its entirety, whether in electronic or hard copy format. Although Rivian=
=20
has taken reasonable precautions to ensure no viruses are present in this=
=20
email, Rivian accepts no responsibility for any loss or damage arising from=
=20
the use of this email or attachments.
