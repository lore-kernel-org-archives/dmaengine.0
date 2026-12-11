Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008986;
	b=3/slWGVPp8w6eX0ZsjD5mGLsG35k4ZPy8K+2xjpKcUcrlWGZ7E+ucGvHlzbTMXNP1E/a
	 Ge7XzjlTWX99GsfB7Ii5edkLQfPCeuIUMDVxtGjRRICwQtVss/nKWP6UPzJORwEZgTZ5+
	 C2LU1XCszJDc876tDTRZXFZs90c7Om/cEQiY3lkH+8HE3PlYUFTCKFORFGiKyZSox/DUp
	 qBP5P1/aM2OYHifUiKFWQQ8qEdKh/U2kyKwSzNZA/RBfM16kO8FzaSqC3meZ84QPu0rfV
	 sCn+3AvyQvMYZvyaNZazUvV4TuPDZBsO8WcT6zj9dAaOOMgslyLHSAb5mErrLe/kYGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008986;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=K96/RgJABuuon66QSNQ1JvsRqK1UnSVd9pzP+NaQdM0=;
	b=sSz3zDv9vAQGbtrq4iw2H2mvSpmHf4CMeoT66aghPIHFKPqj0MZ1qH+47TBiIl0Nb3Le
	 qefSA0VL9C3H5Z9Ts1dcnv4ljaiTrUFCTRXh/eVfwqGyYntal5JKKwWK7K4dK+s4KEynH
	 shRg5ki228yg4iNA5xcTOZvra7DKGKwBsF2URsWZW4+qLna45IefWETYN3K9czA0TtnIP
	 sJo4LYEmtEKg6Wqhw26gZztOiJ6PC8bR73wRPY8TreI8Otd7xyzPaaj/wINXkUe5bZMy/
	 XY3T7/hPUQXnaNRzwdpJ/mL4UOIE840rDpbsSsQN0QTbyMG6Lnx9jviUlMfrwkrFsag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=JpslguH7;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B749A606A327
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 17:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B749A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=JpslguH7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1797008971;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=K96/RgJABuuon66QSNQ1JvsRqK1UnSVd9pzP+NaQdM0=;
	b=JpslguH7DqANegFwll29jb7lAohRtXlzq25T9YEgfbbt09em5ZiPbsoSF/yajRW9rWailL
	L6F1my3sOkpKD2sUuCn2dZV1AbO0rAl6pDdMxAoWyN15iS+Kdi5kG7iJOOn5OebZsgPeUp
	yaQBnnYSD8EpJdmnBshn4lB90lxs8Fc=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 7bae8fd7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 11 Dec 2026 17:09:31 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Fri, 11 Dec 2026 18:09:24 +0100
Subject: [PATCH] dmaengine: edma: update email address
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-master-v1-1-b489f1181e50@kernel-space.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3dzE4pLUIt0Uo+SUVGNLSzMTA3MloOKCotS0zAqwQdGxEH5xaVJ
 WanIJSLdSbS0Au5xSpGoAAAA=
X-Change-ID: 20261211-master-d2cde3996407
To: Frank Li <Frank.Li@nxp.com>, Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, imx@lists.linux.dev, 
 dmaengine@vger.kernel.org, Angelo Dureghello <angelo@kernel-space.org>
X-Mailer: b4 0.15.2

Company name changed from Sysam to kernelspace (all minor). Updating email
address and refreshing copyright.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
Update company name, email and refreshing copyrights in same lines.
---
 drivers/dma/fsl-edma-common.c | 2 +-
 drivers/dma/fsl-edma-common.h | 2 +-
 drivers/dma/mcf-edma-main.c   | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/fsl-edma-common.c b/drivers/dma/fsl-edma-common.c
index 513b0f4e5be2..afc330e1561f 100644
--- a/drivers/dma/fsl-edma-common.c
+++ b/drivers/dma/fsl-edma-common.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 //
 // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
-// Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
+// Copyright (c) 2026 kernelspace, Angelo Dureghello <angelo@kernel-space.org>
 
 #include <linux/bitfield.h>
 #include <linux/cleanup.h>
diff --git a/drivers/dma/fsl-edma-common.h b/drivers/dma/fsl-edma-common.h
index cbb077e98f55..cad677e76fa5 100644
--- a/drivers/dma/fsl-edma-common.h
+++ b/drivers/dma/fsl-edma-common.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0+ */
 /*
  * Copyright 2013-2014 Freescale Semiconductor, Inc.
- * Copyright 2018 Angelo Dureghello <angelo@sysam.it>
+ * Copyright 2026 Angelo Dureghello <angelo@kernel-space.org>
  */
 #ifndef _FSL_EDMA_COMMON_H_
 #define _FSL_EDMA_COMMON_H_
diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index 77a73cf679e1..4aca008c4a6b 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 //
 // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
-// Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
+// Copyright (c) 2026 kernelspace, Angelo Dureghello  <angelo@kernel-space.org>
 
 #include <linux/module.h>
 #include <linux/interrupt.h>

---
base-commit: c283b6cbdd9cc1c8e658d629297abf7a8a309273
change-id: 20261211-master-d2cde3996407

Best regards,
--  
Angelo Dureghello <angelo@kernel-space.org>

