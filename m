Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932923;
	b=cOTNckuXmhPtZNxJDf0/ulEF0ppLO1pak3scWRHNlAmgA1mMVc5yI8qeVtFLpjZchlxe
	 kX2ATKtSH7khfMtCPXrMJpQlmOSnzw+mbDLXVrYMwp54Uj9lCe6zetN6m76hm/jSQ0Yzo
	 SUTqnv2a+b1hSiemGQTuqRs941M3tr8R3MIZ+vX1MDka87V089Ed5dUIKjfTglTWiuCx5
	 x96rNxEBuSelUsRSnrWC2TPoAZrTlcuRu0TYZ/lx8D2g0UhChEF/TobWXoBuwk1qilcLK
	 WW7DJdMdKFj8i1bdK/AIVD+oIDNg2Sw6JktjSDGYzzny9Ee64LjQJ/wws+7xyMbr9Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jpn3f5bbDnAPLTEa+VaxCV2dcEWXJm9UYuR+mngwnRs=;
	b=d03ArtkhudYRIJA2NkRPVWv8iJ+mUIB381HWzeuquYBFiEPFvGHRYMZROsGrI5230Nij
	 vuEM2b+pZ6rVmiRsbI2ZL9rpUsvo4v80tHPN6BEsnv+PbietNOVXaK7phTK9r7/IcCvBF
	 crlFMmhTgv/NpAI47akO85ADDsSMefb1DoyKG0fNV2WDeMkxClwYH5P2hdjFtsl4K8rVi
	 Ezqc3UQ9HsKGiXYgkmLG52DF+W1NQsRX/ouyEOBNH1KU2XLIppuuOlVHc3RMkNf+U3Nzb
	 pc/Vpo5WEtgH3e2f0qjNOoNP3IQtirQvXRGlCFsRsQEJKtk6Y//oQ2LsryCfBSAPNow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jx/YRcta";
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DEB606A324
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 06:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31DEB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jx/YRcta
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso4077138a12.2
        for <dmaengine@vger.kernel.org>; Sat, 28 Nov 2026 22:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795932921; x=1796537721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jpn3f5bbDnAPLTEa+VaxCV2dcEWXJm9UYuR+mngwnRs=;
        b=Jx/YRctarI3xUvi0Z/epZcw8gshRgGQfCoVeVpf9B0dL8Rj9IybgJDPFvPYi/TyACu
         A0szf9VRKiuT5ywXPF8Izegjw73zlVG1JcMSRCGmvsxGANc37ILrexv/c05sx934Lg3c
         ykHeoWFtSB2+ehlkLRa6PYWyAEsFuT/hMusz/j8ubiFmW15a1GqZBWbRZu1hG8YoPDBQ
         jM8WYrtzWrx99dQYpLg980IPQFGuIKGAWgWizp8VZNDOeKWr+OfnBse5txfl31VZNLYK
         anHmiY61miezswskug93K/D5e5rRmFUc8h9PzHi2pQAu5NuDNY6dFpxbLX4kWvikMVop
         R5lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795932921; x=1796537721;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jpn3f5bbDnAPLTEa+VaxCV2dcEWXJm9UYuR+mngwnRs=;
        b=pUXncWri4DHsP1q9MQPQ35QOlAbv32IzM+0lO0aUpHXLFfYucfdVqKSmrd08d+TMQQ
         uFb1XA4fYFwek+4FIfZtXKEV/muvavJt6AGGIQ6e5fu6WVwTNBDKzqcWQ+2NjBrTBL0b
         gRLyRP91zTygpiW8xqvPgxteN+z5zC9REtk7tysMDvfcV28exwtdoqphiM9nYJBVX2ji
         JQiUOYHruixxufO+npNqVHTZElWO0TKK4g8svninnjWZZakkZv4Iv0XIJGao/JYoJIrq
         t2mh9WI9ZvsKpWnh/t5GyZGfzWFPeH8h6ubHTdpVbmfzd0Vtd19Me0ssFWqk+Baqxc/E
         wQGA==
X-Forwarded-Encrypted: i=1; AL+hErGAnQf5yFZ56h/hTsbZRZpPfb68SpfDs/m4xvTod5Y6nf0rDyCcwR93azMzLYxG+d7170VixCWUh1o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jk+fECd+jqwlMiezYRgyjLl7aFWhyWmfgbiyIGsy92sTA6Vyk
	qF6kT1+3rQFALjTYt8dg5QdQOLDxbn84HNnUBTpzNeiiI2kP8SNc6ry8
X-Gm-Gg: AZFdTZcVI+r43lpJxYeAjUiPhZuLX6KTdaOiNGMEpZogcIUvTQqKOe4CrkfVNn9cY76
	TECQublCyqZY6iPdxTUeUYfZxirrzL0MREf/QS7RgRXnNxKC9U+ASDaXycBHgVwnHm37PzaWabW
	jXlWH61dJCsx2fRWFzCBEpLVIgMJ2OOEjDFwlT8+cCXb053YYLo89yUc5eRfTal7flqdsAflUOw
	i16s3qUCpyDwBqgtFI4v8F1zmMMAmGfQBVYfLwrWxAZR14G3BAOZabf2IxufB5CzBoSWtB0XUK9
	1LCgLyWXZu3PKG6fmMXNZt81RqbA8olmF+Y3FeJKu09wV6LeIG9lMsCLSCK+tmTwY8Q76fwN54b
	uuhoIEjYTJZtupkltJm3/7LtUybFcsxLbv2KfgzYNwW/OXfFP9zbib6a1ojH1vf/aALgRzT4/MZ
	ykNnnqqrh/6UwdAIX812MiLLCRB9YPUolA3+aNeHffESrMjIYDIbxvauxcvWICrkYNDSeMuIfeE
	gt50NAyIKSO9liG+NGsJkVGDsWB8J9nIYXxJrDzZaiupuN/J8cL49hBV1GN988SpmOh2xISola5
	+d+c5fUGG8c9fOuOGbvNBHllohrL3+FwMBVYI1wrHiUrb5kRzq5PT9H3I4rNiQbQxFF6rxW3olu
	yP4rChe+YO4ZjrtvpPrhRiA==
X-Received: by 2002:a05:6402:210d:b0:6ac:c1fc:8a98 with SMTP id 4fb4d7f45d1cf-6ba37ec77e3mr23335254a12.42.1795932921234;
        Sat, 28 Nov 2026 22:15:21 -0800 (PST)
Received: from nixos-macbook (20-144-89-188.ftth.glasoperator.nl. [188.89.144.20])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fa8basm13323361a12.20.2026.11.28.22.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:15:20 -0800 (PST)
Date: Sun, 29 Nov 2026 07:15:16 +0100
From: Jacob Procee <sn125164@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>,
 Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa
 <neal@gompa.dev>, Martin =?UTF-8?B?UG92acWhZXI=?= <povik+lin@cutebit.org>,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, Frank Li
 <Frank.Li@nxp.com>
Subject: Re: [PATCH v2] dmaengine: apple-admac: Fix position one period
 ahead at period boundary
Message-ID: <20261129071516.0a3c7bc2@nixos-macbook>
In-Reply-To: <20261030073909.21966-1-sn125164@gmail.com>
References: <20261030073909.21966-1-sn125164@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; aarch64-unknown-linux-gnu)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi Vinod,

On Fri, 30 Oct 2026 08:39:09 +0100
Jacob Procee <sn125164@gmail.com> wrote:
> Speaker playback on a MacBook Pro 14" (M1 Pro, J314s) underruns at
> irregular intervals, audible as a tick: 8 times in 3.7 hours of
> playback. Where an underrun was caught (4 of 8), the ALSA hw_ptr had
> jumped by one buffer size while about 70 ms of audio was still queued,
> and a kernel trace showed the DMA position stepping back by exactly
> one period at each of the 6 underruns it covered.

v2 carries Frank's Reviewed-by and Martin's Acked-by from v1. Can this
patch go through fixes in 7.4 and is anything else needed from me?

Cheers,
Jacob
