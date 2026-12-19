Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679950;
	b=qTTsGea5NMtTv7Qgky3Vu7TeoudhhxetVGyjBMdsW7HEqgIpkzBA5dkLdVn11zO6GiES
	 LXIRtAV/cjqWrqE+t7gpkO5ON+fn3+Dt01b53o9XgV3m/23bR3YmYmQIYQvaXCQ7Eh/sV
	 V+x8MjdHstWAcQI2oEGhgkDWwj74tWu4lypg5T4kW0HVAyU+PsJGUYU0lAsNMSBa8Fl3v
	 gpg7M5qFOLGWf9polVgi8asaCak3MFUA1dvx/pAIGxkNuHl9rwwK5gd9eEGEQXKZF39PQ
	 vSbQ4J735NCZMnx0ITxaPi34kGG2mXRMbOYgHMLncHsSSquweXpqZwDza4PGOq1aadg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679950;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HuNDSusUm+wFJAypvQAwnHn7zQ5Qf/HRGeys6D41YFg=;
	b=GDo3eGYpOvG0KAOMI98Sq42VOikei2FSZ8oo3BGBMpYqydCz5GmWvASqKPUcbd1GkP5+
	 MU9QnXlwWQLF/dexFstkckdpNbHqCXSEdUknIqgf9bqpaePOe1GK4BmyFwApYnZ9nW+g+
	 0kw48iWvNjKsj0pOfkmo2ZrrSfq0dXtP9YI2E6isCCpPLaZ/o9wmlyJ0PTHZv5mzBd2ji
	 D8G7tCbM0zj2PcB45efh/BGg6i4dtHhwfrTTm0d7z4Mx3mAaiV22REYQ3X1OgMS+2evF4
	 rqwwRnwxNs6mRXiU1H4ZWrQ7hlRzPxQzupsu3nnKtELOkJ4nZ3UW2GxVMYOJaqT+CRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=owYbiiqe;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88D5606A32F;
	Sat, 19 Dec 2026 11:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=owYbiiqe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680067;
	bh=HuNDSusUm+wFJAypvQAwnHn7zQ5Qf/HRGeys6D41YFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=owYbiiqeHVy7z1wMlgMLnQBd9dVEjHDUZbneO1n63caG5eZTOYL6DmF1jM9tOlhsY
	 FjnnEfgLVd/MzLcm64INkYvxuD6pG5kXS9JA0xaIzyDDoAQ5IAHcNoh2RTlhT83JDE
	 rM25EVRdRzds305xjW/x/p/t0ZWcgqpbuSNTmRZuzOsVAjPz7G8rTYfYF2AJybBKhY
	 DcPtCM/1d9UvHqTG5ppzP3VTkkpZ1a0dOsPIIKbx1CS5LtzCrQcwnGGpizNvR5E5QH
	 VBwm5sgTIr3kDliXnwd6t+8Z0AizsAIjyvhJaNTRcp1PaWrzLGCSmNbsa7lzECjm8N
	 voujfWlZjX67w==
From: Jelly Jia <Jelly.Jia@cixtech.com>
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
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 08/15] dmaengine: arm-dma350: Order includes
Date: Sat, 19 Dec 2026 19:31:05 +0800
Message-ID: <20261219113112.2900649-9-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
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

Sort the existing includes alphabetically.

Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 316b86ebdfc08ea01f05a32910bf34b37aa30e32..b8b1bb1fb2f980febe489a6441753ec7e796a7b9 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -3,12 +3,12 @@
 // Arm DMA-350 driver
 
 #include <linux/bitfield.h>
-#include <linux/dmaengine.h>
 #include <linux/dma-mapping.h>
+#include <linux/dmaengine.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
-#include <linux/of.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 
 #include "dmaengine.h"
-- 
2.54.0

