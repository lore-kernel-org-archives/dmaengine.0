Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680562;
	b=kJfnx6WLY4nmoFdUbglkFEtXe9Hqrp399ypiIWSPo5V3VI8rRA8BLEKVQZiAIBCX9hDr
	 VbKN6YZJNdly9qnlZ+zJi5LNq9e52LlKdjzPm+RO4m/c4Jr8QzvQxnYqw61/CzQJDurJ8
	 x2yrKg+/NBbd3RVlZJl8+aTk4WQEc25ioQ7PDuXeQCGRghxEU4dKD2IbsQT/a3Tw592/u
	 WcQdClb6W8OCAk8ykmu32Ecl0JJSFMB0MgSUoKuHqjGDtK5Mz5NNvkHHTiLE9yXBySXhb
	 RgwkFZ/xW9yzZpglOmAb8uRsbxjtKcf3RNEMUNpd/QSa9xkpKyyzssraKovtK8pbLRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680562;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+F+P0WiWvl3b+zOF9x7KteRMZoexrJ/KcrDKfS6HFSw=;
	b=pLzvFWTXOVZduzKIectuU6+2ktcrfzUkSg1k6Wiju0bmRwNXoRdjt+ScRX/SYl2OHMAs
	 WAULgGv53VETYa3/ch8GjRlK1sYJzJTVOmVCBm1lumF0KgI7t4265xPclwc+VW/IB8TI6
	 e29/5NngFlAnATU48VPHMlCxh+yaI3tC0hwMcXWztmLxG85fA3MWIRL1MqrqjzTNSt1kK
	 csjPCd0LFxgsziOLxZC7F8fWbERcxrA6B8XoPVvbD45q4tozHZVYSxqtgrBhbwfaBygKf
	 xwR1pJ3hmScZDnkY8oXUOR/zEDVZ5hYm7a03p4mvJwo34cr2BVSZT+VqFuJv4y6OPmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3yXRmKr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C66F606A32F;
	Sat, 19 Dec 2026 11:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3yXRmKr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8596D1F000D9;
	Sat, 19 Dec 2026 11:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680561;
	bh=+F+P0WiWvl3b+zOF9x7KteRMZoexrJ/KcrDKfS6HFSw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y3yXRmKr0mp2sRWCH8XuqqVNQaww9WdIT4qWMZPPMoOa1noaaH0EAl/V9LB0veQJe
	 u5+NhEurGwcHEpn+ej3QxTxAmaAfl6OwhR0PohLdobAM/E94POWS9MutbLBLOW3tKr
	 8RJX+XKwNa/Em4cqVxEANH5tigUrml2R5/CvegE8m26TMQ5OjUjMYWEF6A99aPazAN
	 7DagiOrTYFI1mBbwlXfWmxaiE515EldJbfpXr98+aMz3jKQaj3jIdFcp4AmWr73X94
	 FOayaXkuRB3hAk1M+ntmAgwX7VSidZyHGfsyv3sfnuBeLxvWa+MkJ+rCiGM3qqoDa5
	 MLPnHWNUdMBQQ==
Message-ID: <sashiko-outbox-279408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/15] dmaengine: virt-dma: Add an opt-in queued
 descriptor lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <Jelly.Jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219113112.2900649-7-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
 <20261219113112.2900649-7-Jelly.Jia@cixtech.com>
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
Date: Sat, 19 Dec 2026 11:42:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: arm-dma350: missing Fixes trailer for
  submitted-cookie status fix
--

commit e6c6d759ad8d7b1f1d6083a57c43afb8c228e400
Author: Jelly Jia <Jelly.Jia@cixtech.com>

> dmaengine: virt-dma: Add an opt-in queued descriptor lookup
>
> A submitted DMA-350 descriptor already has a cookie before issue_pending()
> moves it to the issued list. Its status query needs the queued length.
>
> Keep the issued-only semantics of vchan_find_desc(): existing callers may
> inspect active hardware or dereference an active descriptor after a match.
> Provide a separate shared queued lookup and opt DMA-350 into it.
>
> Link: https://lore.kernel.org/all/sashiko-outbox-268391@kernel.org/
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>

[Severity: Low]
This fixes the arm-dma350 status-query bug where querying a submitted
cookie before issue_pending() returned DMA_ERROR with zero residue.
Should this include:

  Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219113112.2900=
649-1-Jelly.Jia@cixtech.com?part=3D6
