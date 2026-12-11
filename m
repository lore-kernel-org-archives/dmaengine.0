Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797020273;
	b=fYGOXnZ2DmKlKrx5MHrr+96CuMPCHZU3do5CaS+R+UARCr8OpSIFS1InGd0tBEVH9plK
	 zq7izQzfVU1Ynb+g3vwCxOeAIRa12lVAgbaMzVznd+l8Vc/fy4vXs0pKKKsw0drcI/IHn
	 av9Z7SnENS1v8UC2P/E/zY2jcwH0wcdt89+MSuOstjxNMnsvRH/uD/JZ6GUUf+PNJctSE
	 X7qYBJXE3++3y/CnAWpcDowpklUj5gMNZBmda1E5BSfw+v/pmXH+VruUcU2HlRaMvEBRH
	 awlc5jBa/CevrO4/9BmdInFvbtuRdAWirVMbNHpzZsDGtkTEXy5dHyNbuhwPWClF6Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020273;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q4pQ7luy5bKxBldDm3RroHsAJWPgM/zCqViBRPzBpBs=;
	b=VMwSYb1crc2TcvygEfrSIThpio0eGHtFa81t/SAnDQqRP3Ifh01BxVF3CMQK8jHYdHnr
	 qFfHjNLwbTgr9skEogCjmgOP5qsaWeET0W4suttKU1JapD9EFkukn+VwBeqRAP9pHXkZz
	 mPnTqnJ5FRbVcmivDNutPbb2zy9gPhVdR3shEhj7s4Wta6N9YtQif8Lpl5THhIKrNc3Hk
	 Vn02hq8Iicme+qIQupn4ZsdmalhX7yAGNp8qeVLu3AXF0Zn+gCOo2nngPbckiSoe1v5m6
	 qW5FJDCs7yOJLkr/bHDeVepLSy7NjaLH0wNAp9/BnNiMoH8EQeyN4XM4phKT+VKWHYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jf0PU/tJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D873960A2617;
	Fri, 11 Dec 2026 20:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf0PU/tJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797020273;
	b=UbAPkmN+U5EUZUAtAzWpTgN5gcmlMF3PWLpB313ZcY2UzfkYkaCnIU1LOWm4ox3zH8sy
	 uTC2uUKEuyxrQ8zyPuahFgp/wV1O1DP0q4EKRHUgGenxxZ9IBvdA57zlfqIb4bxRofCov
	 tCpP1b7IAGpt7H075AeH8AOvmkZmbbTTUgT4M9qHi92+KXW/UavvoKoj43z5BiswZMdeX
	 Jp0oKZyB6tBCQPIuRDB5NHQvNqnZi5AsQJnJlGkopHQRn/wl9xF24Cog1WZFQ/FxSfd79
	 EKFEARi2gLhKnbmMgCtDUfr3Wi/euY3ErtUzGBa6MfWUiOqZb9Ig9RRXZ0vJVtykMiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797020273;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q4pQ7luy5bKxBldDm3RroHsAJWPgM/zCqViBRPzBpBs=;
	b=3iYP4hY0tg7QrGZ67W/tATpNsuPgCY+LOPivSmOpVaOWqDgzecmCUq4Xir2Lhm37kRDA
	 VVb6JRyhwHVE3NNqDsYD9ZPx0OzWmRxHh3RGw09x8bn7jsN3FCm27hE4pHPDgTNE98ebZ
	 jmdxU/1lkcePnIm/3ekVUsTGO0Ochd8txS60KKl2iv1HZx10nEH/XKMZQqqjTDPK04Wb2
	 wa/qCCZU0MprP39O6W2xIhl2GjT3lKvSlIpwVoHMgAcS8qgaqKX7afip5iMkkYfifQgQ9
	 rGQPevVNQt8YK5qlhdrp7hb4p3+szHUeruiPcu2DwDNJZ1WCH0QffQ27XDc7nUe1LRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D487D1F01807;
	Fri, 11 Dec 2026 20:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020273;
	bh=Q4pQ7luy5bKxBldDm3RroHsAJWPgM/zCqViBRPzBpBs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Jf0PU/tJpoOFDj+9KQJVN0F6a8NthuyVk/pajYxq8ZljeT5lXbnLyHd3thgqJSWTt
	 EkTEVK2q/TurgLZ1j6qBf+5bpnftvkpqYDP/yXk5+HuYqblfJeNdmx69jLD/d3zI4i
	 42Q1PX+WphFwu8HFBYpjsUb6l2kHFKYbbKZ5wCgiXftu2NcAGAQMGx1kSHD/8xBsa0
	 GssOxQR5RKjdwx5p6wLvILaRAttleGyfT4N6+mYwsSmgERhIoSwO1EeC1OxkkvC/hp
	 ymv6rfXFMusHsLQcgIiJvEEgWITeDzmuNpwRxwzpbd0ETzIORPIT+u9EUsRK9YYm4y
	 7zr2B6AeR1Zdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C60D552A18;
	Fri, 11 Dec 2026 20:17:48 +0000 (UTC)
From: Sai Sree Kartheek Adivi via B4 Relay <devnull+s-adivi.ti.com@kernel.org>
Date: Sat, 12 Dec 2026 01:47:44 +0530
Subject: [PATCH v14 11/20] dmaengine: ti: k3-udma: move inclusion of
 k3-udma-private.c to k3-udma-common.c
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-dma-upstream-v13-v14-11-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
In-Reply-To: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sebin Francis <sebin.francis@ti.com>, 
 Sai Sree Kartheek Adivi <s-adivi@ti.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797020263; l=1366;
 i=s-adivi@ti.com; s=20261124; h=from:subject:message-id;
 bh=UCqjKK7rc0DzbtVhEYMmSEuFqzU/BVroeJWc5GEa+xo=;
 b=+nBKDTHUdr18dHrmpRGcYgSvT6qf66eNUaW0Y1UtTPO0FEh1C/3oZAtrjCwnDOPdeS1y5CsHW
 uT/ouGu/mYABWMvviFolYIGp028OY4ZtFB4yQ0jS8PXw/mL/ajLbiI+
X-Developer-Key: i=s-adivi@ti.com; a=ed25519;
 pk=EtOwVxmXDuYMgw3DqFtPDBpf8ZvbO89w1fJm4w5yPI8=
X-Endpoint-Received: by B4 Relay for s-adivi@ti.com/20261124 with
 auth_id=1627
X-Original-From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
Reply-To: s-adivi@ti.com
Content-Transfer-Encoding: 7bit

From: Sai Sree Kartheek Adivi <s-adivi@ti.com>

Relocate the #include directive for k3-udma-private.c from k3-udma.c to
k3-udma-common.c so that the code can be shared between other UDMA
variants (like k3-udma-v2). This change improves modularity and
prepares for variant-specific implementations.

No functional changes intended.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
---
 drivers/dma/ti/k3-udma-common.c | 3 +++
 drivers/dma/ti/k3-udma.c        | 2 --
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-common.c
index 5ef111b7b2cdf..7db2680d8c2d1 100644
--- a/drivers/dma/ti/k3-udma-common.c
+++ b/drivers/dma/ti/k3-udma-common.c
@@ -2539,3 +2539,6 @@ EXPORT_SYMBOL_GPL(k3_udma_setup_resources);
 
 MODULE_DESCRIPTION("Texas Instruments K3 UDMA Common Library");
 MODULE_LICENSE("GPL v2");
+
+/* Private interfaces to UDMA */
+#include "k3-udma-private.c"
diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
index c5de54d2a24a6..8a8e2b5e0f473 100644
--- a/drivers/dma/ti/k3-udma.c
+++ b/drivers/dma/ti/k3-udma.c
@@ -2850,5 +2850,3 @@ module_platform_driver(udma_driver);
 MODULE_DESCRIPTION("Texas Instruments UDMA support");
 MODULE_LICENSE("GPL v2");
 
-/* Private interfaces to UDMA */
-#include "k3-udma-private.c"

-- 
2.56.1


