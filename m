Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245812;
	b=irGngIahoKh+mPqSACdvdV9SGSSN8+8DKJtaoRfp6d/ANmlbNcF3wSfwmcAa6yaq+5S5
	 DjG/b37D9b12A9UBaJ19wSI+o2uHUQxoGcIbUNlnSLscmAKSKiuvitGpbpfQ0PHbSWjq7
	 7J7CnA+j5XK6Z5DKm2CqcVjjqH3sykDAs+kAD/ElLvHI9Dc7QqeAwQSQxE6jIaFxy9M5p
	 XmRnBnSOx0ZYCOjQAxWKaIorodouXJFqfQK2y50qvreUVc9BeYPhZptigoKWwIHg0gpoU
	 Etj3wPp2VoUKgqX0Nc0tIrFxb6Rmr+C9xGLEQQgHcbHiM14avHjDuRhkEJsEoe/ywPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245812;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fu+fXSOvY0OK3zXsGAHxRsaBzEsTctCP+jam3BoMw20=;
	b=z+ZnNhBs6fAIcqPSVuXIRo5MRzgiRePP1rdyHm65Ad6VrB0c/MVrF12Kpu6TAAZze8bw
	 xdmgjaw7n2tQmaG1L41CoXhuSrvpTP+j05nBhbBQe3o2n4cPUCii7Ps8UnZ9u/ci5p6i8
	 edIC83K1yap9A6pCU22fIptd7hRfsuz08QUbT/Uk5leT8riBrzqwxdj/+BNmUlb/A7xNg
	 MJeADZITMIg6i9BKvSKXPyG1q+ygHR81Dkg+wBdcTHiJLBGrXjWO8+/ofaK66/A8ORI1z
	 OsGW3FVss67JiktK3P5pgzIy8NQGhJfoa1zCtMO1f7SVQBrAylcBvnH0go5cS7WoEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=Q2lPqKFr;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6609E606A689;
	Mon, 14 Dec 2026 10:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6609E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=Q2lPqKFr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245917;
	bh=fu+fXSOvY0OK3zXsGAHxRsaBzEsTctCP+jam3BoMw20=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Q2lPqKFrS3A1S9rUmvtvzt5pwElo5BoMzeIuaZyUOaNgo7j2BvqJKF+waEXTO2ZZB
	 5TWa2Z0ofioJV6b/qAworfkcFu4ZWlE2fR/ErbkOXGq9AWzKRXwyrPMJor0Pvd9yf2
	 dFijsY53NkDVGUbrAPNtUoMpYE/xl2iQfQe8U4Qj4iaFh1xbZ0Cs+J72tCeI3LrXHe
	 3LEjUXyNT4EwGEbMZ0L+OG80TJVqYuhIBsqfSevz1lKluwOnPJBt4kUEJQJTVM1gRb
	 ezivcDTOd05fNVSDDIHb31xq3/uRRyxTBNm6awmkL9Zkwp4Ps5hjd6PdSUt0oXJe5T
	 B5Kalmtr6xEcA==
From: Jelly Jia <jelly.jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com
Subject: [PATCH v8 02/15] dmaengine: arm-dma350: Fix source trigger bit
Date: Mon, 14 Dec 2026 18:56:19 +0800
Message-ID: <20261214105632.1938335-3-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jelly Jia <Jelly.Jia@cixtech.com>

CH_CTRL_USESRCTRIGIN is the source trigger enable bit in CH_CTRL and must
use bit 25, not bit 26 which is the destination trigger enable bit
(CH_CTRL_USEDESTRIGIN).

The constant has no users yet, but enabling the source trigger input
would silently enable the destination trigger input instead, breaking
any transfer that waits for a peripheral request. Fix it before the
first user arrives.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index ef305a61de36..27c19c279901 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -63,7 +63,7 @@
 
 #define CH_CTRL			0x0c
 #define CH_CTRL_USEDESTRIGIN	BIT(26)
-#define CH_CTRL_USESRCTRIGIN	BIT(26)
+#define CH_CTRL_USESRCTRIGIN	BIT(25)
 #define CH_CTRL_DONETYPE	GENMASK(23, 21)
 #define CH_CTRL_REGRELOADTYPE	GENMASK(20, 18)
 #define CH_CTRL_XTYPE		GENMASK(11, 9)
-- 
2.54.0

