Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858159;
	b=MXGrNda+eRkve2fTPB8Ah7jVoRcna5Rs07Mw/uyijVCpm1GXk43DPY4SIbPC/6Q6EVrE
	 ADxrEnpd8JIoAqybLLLv3cgYojDQyMih+I3Y7H4XMn8bq5cqLYpA66LpjJwW3ySFuDQiy
	 f25/H3BORlg3eNzx0Ln5p8nTuGMziGN5TkrkCqW+3l9y6yYNKgqSh0jYl84FllZz+HJ4D
	 h4IkIaJ161QSLt957ypqz1mJOPjQd7wLCgxzufBtudvaWQEbgJocApbo88czqeA94LpxO
	 qV3NzSGzkBnwRbzzUonh78xzrBFVBnaNsgbNErI5pScF8cPYYqI5D0aUY7TgMAJKS9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lvG/pVlHSYMq/VgN0acHI4Ht/TDbihRU1oRrhx5e8RI=;
	b=0vgo+ijkzLz6GQc0GAEwiqDqy1lxmo1N/ESqyPUzI6vkPD0qSbhqoHmYRg6CNNF7s3pu
	 oKeZGHCfzEmwclqnNAK2XdQwzjXySmzaqDFe4GZqhJYdYM7HxQ/TAD8JA7Dn+Mpz2BqwJ
	 febo2o3cAZWeE3sudEjMzu0JFCsPEqoWyWisrIReQ9GsfXW3DioYhhcylkKpYY5gZ6LvV
	 yGdcCTlgiV/xbpPZNfCaoN8jXtR+VJbErWRpvrts3qgqZOfXFLzOdwX4dw4jeCNDZq0V5
	 GfDy3ABpmZldyJyyqUuf/oPwAULvrHEOGeW1NqIt7AkXryMYFP/1mbzx/KYPNWBSXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4Dt46tB;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7A1606A33A
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 13:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF7A1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4Dt46tB
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d28f75d62so595226166b.0
        for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 05:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797858157; x=1798462957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lvG/pVlHSYMq/VgN0acHI4Ht/TDbihRU1oRrhx5e8RI=;
        b=n4Dt46tB5Mdg/hI2FNWVOsKvHX1obhfm9I6bbkVGNH1XCxTXATeIqcwiIDOY3syuRG
         tPuyNH5sYMb8qiexipmPPgUvsHtAULs/b3rf0zNebgIs4UpQS4AahaUE+VarWQoZVIKP
         LBcx4g0kTnl9xBbuFdpgYZV6WjAg0g9jvKn3TdXNGr/5nrRgJYbBRfSQjXmd3CClofAY
         rgYJsTu2Q8S7N8VTUOdY2nQnOMKSLh6awMWuFbLaNlBOySuJlI3Vj2WQnZmECoIxhwog
         Mxp0p9eKrMpE3dQwNszy105pD0Zv9gTckf7NioWgT1TN0zxyvV9/hmyi0u0Vbycx1lle
         AEEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858157; x=1798462957;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvG/pVlHSYMq/VgN0acHI4Ht/TDbihRU1oRrhx5e8RI=;
        b=ZUe/FkJx+4Zg2eJJEsy+AngmYoIssT+WScHcFJ/5rMRILQzq228Fu+JGgZ9OIwdFpu
         HC12QVRmtktr03/xUoju+S9dyaYdABNtMzs1clCJSDiISrRltLzfLOfJGtcddzBWQswS
         efHGKkrGNuG6Vd5nZxlSyA08G+ZiCPiJKBK8UHoG43QPIk6rjVgwDPvTZNwcPplIq6cg
         d9/q465ZYxDo7urkPcYDp7NTQzlPlo4UEAW8xH/3B7CxzM0Boa+joel8RMwhNrp/w1SZ
         tn/8KvBryZPELMaC7bg2N6Qlm/CM+rnChvckIML9qmZu2DYFf/9RASWm9gYoq96EYYeG
         xFQA==
X-Forwarded-Encrypted: i=1; AL+hErF1jfc9WSXhAh9GD0EIHNn5IKOo3eXNGeATavL5NGlapIcE0nozrHT0ktTnSG4wltgpYBictk/wfWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3isjLgKMVRDnpMcV5JV5w62mLUwo8SDVjKLGFc1HxZhuHE7mi
	HUjlnlPH4aabMoP9Y2Mn57TRH8J8PhcYUyRgtVJVPfqATE0mf/fOh650FjsHlkRM
X-Gm-Gg: AZFdTZci+2AveCwQYhJ8c5zHMQCwLwlB7HMGqHINyYSSAeUaTTvleT0yC9F0rRD8ik/
	zQjKkZxZFyY0xbo4m8vPaF3VDuiONwTZeqgkZO6MM78I5GnhRMF6DimbhOGS7RlgZgqvk9LrP2v
	iTvJd1LakMNNY2Q9ukkRseBoNQr7yKspaPVTn1dif0EPYU+ytJYv12AKUcc3uSc0dPhTHA05Vqb
	CUxL9YHmrxSqtd8x55ud7j09FBBagUskzbVC7JWIGdHagZlLCNqyIYYkA15ob0vSYYRhELWIahS
	FzCoKSKsAoRhHyN5whz12uS3Hn4jnh8MdtpzLGeSFKc0YGd0c53v2fZmA7bSqNimz6SGKHaVV7H
	OZhGDp16icFWCryc40BeHBUzUd/9ud7Al3kJmeB5rnF3ATaMCxsCeHjt/Jw3xYdiq+glSSnyfFx
	5AldI4AyAVrRchouNOHZZdzR1CFLSgnoaUIfW9WxHoTDlejuoKK1oBU0geyeUScClfbxPNTg5/Z
	USNl3NSN25KnQzfL5zwoc/QvajsiBmgxP0uGdOLdV5CXYd6NV7sQWLnVq3oRrmyv9hnrI+i9l+x
	WNunU0GA9WEBNs+twzLwxlEr7m9wQLh0uDOoUFiY1+2ye3xaRUU9nWbQ8889nw==
X-Received: by 2002:a17:907:9443:b0:c55:8652:d13b with SMTP id a640c23a62f3a-c599c655826mr424720166b.16.1797858157024;
        Mon, 21 Dec 2026 05:02:37 -0800 (PST)
Received: from aragorn.endor ([195.136.82.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2916sm172580866b.34.2026.12.21.05.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:02:36 -0800 (PST)
From: =?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
To: Mizuno Miotsuki <founder@crepuse.com>
Cc: vkoul@kernel.org,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	krzk@kernel.org,
	ulfh@kernel.org,
	m.szyprowski@samsung.com,
	huibin.hong@rock-chips.com,
	rmk+kernel@arm.linux.org.uk,
	sugar.zhang@rock-chips.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] dmaengine: pl330: Fix unbalanced runtime PM
Date: Mon, 21 Dec 2026 14:01:55 +0100
Message-ID: <20261221130228.56543-1-krzysiek.sokolowski@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261015-review-pl330-pm-original-v3-v3-1-5be09f37df77@crepuse.com>
References: <1650450456-34351-1-git-send-email-sugar.zhang@rock-chips.com> <20261015-review-pl330-pm-original-v3-v3-1-5be09f37df77@crepuse.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Oct 15, 2026 at 07:58:08AM +0800, Mizuno Miotsuki wrote:
> -		power_down = true;
> +		power_down = pch->active;

Tested on a Powkiddy A12 mini arcade cabinet (RK3128, 4x Cortex-A7,
256 MB RAM). Its SD card controller (dw_mmc) uses the PL330 for DMA.
Without this change, combined SD and USB network load gave "Runtime PM
usage count underflow" and "pl330_update:1678 Unexpected!", and then the
SD reset path oopsed in dw_mci_edmac_start_dma().

I have carried the same one-line change since 2026-10-12, on 7.1.2,
7.3.5 and 7.3.9, with SD DMA on by default, on the A12 and on an A13
(same board). Six rounds of combined SD writes and reads, USB Ethernet
traffic and all four cores busy showed neither message, and none of the
boot logs and crash records saved on both boards since then shows them.

Tested-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
