Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022152;
	b=AslTn/VsOtdQmOWwS4CS+4Z+do7LU92Ue6EGiLCYSs/l7ubAqLiE5o3Q71DsNXvFH1Bf
	 n0mX4Jg2AaMWcPuPU3in/KYOaB3H+/hU5iGH+KC03mOJlPZQ12aKXwWQcGiJBiiZJH1Zv
	 gF0nIld9zkPRrWgg/94kHKmMEa7dUG3sd0RNF+TaToUh1P1ZkFpTISqB1Zj1we+PgVVsr
	 rujECWPzmoHeUNKe/ex34IQlUmNG+zCQ2mCo/Kw3q3eBV3XVrOSNE3RRG/rduSpxtVUTs
	 CMkPEEpbTwh7SyErTLvrPWqwZbZbN/IK5ohEq7xdd0QZWB9yvDkP8CJVExuG3nV5hqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lgYEwCKioCJFenlehB94Yse+5rfkClWc5UZMMl8R79Q=;
	b=Jy12PyFiNkZUbmWcFodFkh9wCkF1ZAq5h28JbDuWYNjrqaAW9gdxmibFrOIpUI+crM/A
	 egxTNeosH0nebakIGOcGA3koxQaT46rW8hjmQAjH0jDJrrj8Zh9F6ptqPiRK/HHD+sGpo
	 BAI5wFW879nl91m7135QtdNv/aaPvahz5IoFRpWN2+nKlNYvqdpsdb5oA/5lGeto9PITG
	 sN1+G+gPSpMLvc+GPlOsDmp3eZPBWgVE9llt+IOLUhAupexD8Dmio2i3pKdS6uuvxqykj
	 g4Schbl0XkKdz4tMppq/iXtnUAKGg1cg18e97R7h5iRQrX5/KzvEensKPBoxJpkZitg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDAbkyE2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000D2606A6BC;
	Fri, 11 Dec 2026 20:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDAbkyE2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D4C1F01569;
	Fri, 11 Dec 2026 20:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022151;
	bh=lgYEwCKioCJFenlehB94Yse+5rfkClWc5UZMMl8R79Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KDAbkyE2HWJQ17xIDZ79rn1/W9tpL12IoN8Ci568lEKFjJDpbPJtSLvj+5yxVCrhr
	 hHhRsai/WqKxrhIsvTuYK8Wf7rShvQ3jJdvo988a4YwW/nEnyTpmDAZjChVaYiT+AE
	 n6bgphMDBmQxXHHsnE9/rE3se+RrLEkDGXB2NEa+QyOqhuuyx60jum3v3W/zIq24Lu
	 y7LNN2pvYbU2HuJ1gNcTGNwMQ7EejGk8udabl4S7Bzqs6iZzl1zg84deoJ38Xw1uad
	 fX1a/Ly5mWhA7UjF8m9FkClL0JIFdMJ6Y/7FGdMJ8CTnLZ7H+9FZPSAKkMJJwF9GRS
	 jbA4PYYSogEmw==
Message-ID: <sashiko-outbox-264580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 18/20] dmaengine: ti: k3-udma-v2: Add support for
 PKTDMA V2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-18-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-18-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:49:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: ti: commit message contradicts udma_v2_stop()
  PEER_REG(8) write
--

commit adff69ac6a566cbaba365ad8432319b3a70cc780
Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>

dmaengine: ti: k3-udma-v2: Add support for PKTDMA V2

This commit adds support for PKTDMA V2 to the k3-udma-v2 driver, including
unified channel resource handling, DT flow-to-PSIL resolution in the glue
layer, and direct platform IRQ lookup.

> - Remote side configuration handled by DMA. So no need to write to
>   PEER registers to START / STOP / PAUSE / TEARDOWN.

[Severity: Low]
Is this statement still accurate for teardown?  udma_v2_probe() wires
ud->stop to udma_v2_stop(), which writes UDMA_CHAN_RT_PEER_REG8_FLUSH to
UDMA_CHAN_RT_PEER_REG(8) during teardown for all non-DMA_MEM_TO_MEM
channels as a hardware workaround.  It might be worth noting that exception
here as in commit "dmaengine: ti: k3-udma-v2: New driver for K3 BCDMA_V2".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D18
