Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937246;
	b=pf32qxZtJOUxQg7HAjgU2lxWrrrAql38Qf/lPsFg2KvyrZ9p8LfCH7hgX7qFnlDV1yeb
	 CZ2O7E61eEklElZ9Iudpav99En6J/beuIfUUPZm6nXCjpEuSUI6uumohUEHJk/GMdU0BJ
	 5cGaxJwX41YOzRBSRmMll9KP60WZuUbRkE+aYXPXSjZibJgoo9k1z2NHjrMuRt0aeW01i
	 R0VDEYLOg1OQJ4XRX5bUsfj4Fn0AB70o05/4leuPfsXxQeRbMznzeZq1EBOTsKqRSG+u+
	 QwlYTq2Ksx0N60D5Gd0nRetRWgFswzDmXEAlOeFoObcEzx0cvAYM/+GgWVBf6vfO6mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937246;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZS5ttg79Nii/+xf6FBuaYdQqRsk5KrlZ/VBvlhdcrLY=;
	b=ZmpqvSKf9jEVUW0t2OvonzlbpprU7Nm0+4NFVhStxfZ8/VbcHlMT1l3er4OS66kZFViE
	 NPpi/R1oY27FQkjJLpTVnEKoFUhFPN4vSWKVkWTBDbrsxh/mL6EL3kd/o0Fm0sfcf+BDk
	 nxnNAXDnNJw3pf3+MXM7EofjoDdSXovpyh3xO+VA7wEl4qgHY6DhCXWaoz67V0HYBosaD
	 RqsP9vjJsW4rYlkrLRGvXCtluJ9q3NW9eaKy/PHOlGSseS6+v6fMM8JVIh91Gai/s8Ca+
	 qmHamSj0igi2cJJ2PsbZjOWLIPkHwF5WP+QIaTAKZORQQvk0gugy8ejdWXL537ctYzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=UFvia6RV;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=sYVGxvY9;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067A6606A338;
	Thu, 10 Dec 2026 21:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 067A6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=UFvia6RV;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=sYVGxvY9
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1796937190; bh=ZS5ttg79Nii/+xf6FBuaYdQ
	qRsk5KrlZ/VBvlhdcrLY=; b=UFvia6RVjBNA8/wAcq5gCYO2tvEgbLv/Jd5WTLr+UWiqEXo2kB
	HV5E2OIQ9iHGAjJm7qrIbQyit2+6QbdiDEBQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1796937190; bh=ZS5ttg79Nii/+xf6FBuaYdQ
	qRsk5KrlZ/VBvlhdcrLY=; b=sYVGxvY9zZ0uUa29043NY00+U83rD/ySqdeU3/JMa3VrABYtM1
	Oy5rwXGNaUia8fXIlWMtziaQfvwY2FHi4YXtdqEla5miwPYvf5Na7wk3PleQ2Xs3yRMnPwM8jXV
	jZOuycnwEHyU5vxa1TU5uIThwUTcwhiWQvd4ak1CtNJug4pNVWBKftjHIwf9OnT8RMeWYdXCCVV
	+ulHibesJguxve8XKD9sEnw1cB5peUdo9bIOFN0X14ArsEGn8r7dbPG4ZQD8GYsoPrWzhpzL34D
	ef45u7s4Acb2Y7UuczVb/b8/GYlIpX4DyiOaDY3MDlGN+TpSDr73COw/50U3BiKENRg==;
Message-Instance: m=1; h=sha256:2hVIN2q6lELrvUuN2KjdFISL/AEQn3NfDGOolWsO
	0UA=:wQd44No3Z1VeG2Yozq0KHd6edVT9a0vAcWQLRcnF4fg=;
DKIM2-Signature: i=1; m=1; t=1796937190; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+,PHJkdW5sYXBA
	aW5mcmFkZWFkLm9yZz4=,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PHZrb3VsQGtlcm5lbC5vcmc+,
	PHNraGFuQGxpbnV4Zm91bmRhdGlvbi5vcmc+,PGxpbnV4LW10ZEBsaXN0cy5pbmZyYWRlYWQu
	b3JnPg==,PGNvcmJldEBsd24ubmV0Pg==,PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PHJpY2hh
	cmRAbm9kLmF0Pg==,PHZpZ25lc2hyQHRpLmNvbT4=,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5v
	cmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWRvY0B2Z2VyLmtl
	cm5lbC5vcmc+,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:ZO4QjiV1YXUJMx5rQwf3QY0pkEj2u1Kjd9sRPX94
	qCS8VDsQ5eF92QsPmxOUg4djWmU9i6tlZWmM+IzYHFJcDw==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:EnH+QJpbbUe9LDjhaiJ8tJanPKjn1bAkCFcBPVPNmWRyQGU2
	1SQkerqVzX8cXPdaBjMdsww0NkDY7PMYJEFVh9pQl5ql3F4/9/GmDvI3a5yjt0DYFQojwm+B
	c2XJyuLpBSqQJQyu1N7w6dCngVl/eDYa5XMie8GcG15MCS/c2InVOXUZ1H1/P3PQX0Kyi4XO
	G+PBSEjSZlVrif1Mbi7TNl+VIizwOyB/Hx9XI+OCIYO4deTMQBH2MAN199U+86erlRvPiFab
	UdRZtvYU9Hsra1t9G1zeyeU/zuxMla1k+XOvUWcZkbRRs23QnMKOqfwaDzU/YlmkD+ojsg79
	veD16A==;
From: Nickolay Goppen <setotau@mainlining.org>
Subject: [PATCH v3 0/3] dmaengine: Add support for immediate commands
Date: Fri, 11 Dec 2026 00:13:05 +0300
Message-Id: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNwQ6CMBAFf4X0bE23BRo9+R/GQykLrLFFWyQaw
 r9b8ODBGI+TvDczsYiBMLJ9NrGAI0XqfQK1yZjtjG+RU52YSSFLACj4zfaOV8bx2hlOzmFNZkB
 eaA1KWa2tRJbO14ANPVbx8fTmeK/OaIfFtiw6ikMfnmt5hGX3NzICF3xnRN3k1qgK4eAM+Qt58
 u22Dy1bSqP8uKTQP10yuYzKLYhSgRDNl2ue5xfTNPHTHwEAAA==
X-Change-ID: 20261115-qcom-bam-dma-immediate-577133c77c2e
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Nickolay Goppen <setotau@mainlining.org>, dmaengine@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-mtd@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937189; l=3717;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=wQd44No3Z1VeG2Yozq0KHd6edVT9a0vAcWQLRcnF4fg=;
 b=RkNanLxf336y8Ot8WqFittiZ4FKePLQRhYsnH392cTlWrc+FHnJVZDpe1Bf7c8kxB9kH3iDaP
 vrb0c9ECO5EBHTdJ8rPevbgLpB/W0POvbuo0zwwsuTDg0UARq1pCtnF
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

The IPA v2.x block, found on some older Qualcomm SoCs, uses BAM DMA to
send and receive packets from the AP. It also uses BAM to receive
commands from the AP (and possibly the modem). These commands are
encoded as "Immediate Commands".

Immediate (IMM) (only for BAM-NDP): Allows the software to create
descriptors of type immediate, which does not generate any data
transmissions or registers configuration, it is simply supplied to the
peripheral, the peripheral then parses its fields (which are
irrelevant to the BAM). Only the flags of this descriptor are relevant
to the BAM, address and size are irrelevant, and BAM simply passes
them as is to the peripheral. This can be used for the software to
operate peripheral-specific operations within regular data operations.
Immediate descriptors are published on the sidebands as 1 byte size
descriptor, once BAM_NDP fetches an immediate descriptor, it publishes
all recently fetched descriptors including the immediate descriptor
with immediate indication, to inform the peripheral that the last
published descriptor was immediate descriptor.

Adding support for immediate commands is trivial. Per review feedback
the control-word flags are not added to the generic dmaengine API:
they are driver-private flags in <linux/dma/qcom_bam_dma.h>, the same
approach mxs-dma uses. Patch 1 prepares this by also moving the
existing, similarly qcom-specific DMA_PREP_CMD flag out of the generic
API.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
Changes in v3:
- Moved PREP and PREP_IMM commands to vendor range
- Separated out the qpic changes (Miquel).
- Link to v2: https://patch.msgid.link/20261207-qcom-bam-dma-immediate-v2-0-a34c1063100f@mainlining.org

Changes in v2:
- Reworked per review feedback: the control-word flags are no longer
  part of the generic enum dma_ctrl_flags. BAM_DMA_PREP_CMD and
  BAM_DMA_PREP_IMM_CMD are now driver-private flags in
  <linux/dma/qcom_bam_dma.h>, following the mxs-dma.h approach.
- Patch 1 migrates the only DMA_PREP_CMD user (qpic NAND) to the
  private flag and drops DMA_PREP_CMD from the core API and its
  documentation.
- Dropped the client API and provider.rst patches; immediate command
  support now lives entirely in the bam_dma driver and its private
  header.
- Link to v1: https://patch.msgid.link/20261115-qcom-bam-dma-immediate-v1-0-9a0df4ca3be1@mainlining.org

To: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Randy Dunlap <rdunlap@infradead.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>
To: Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org
Cc: linux-doc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-mtd@lists.infradead.org

---
Nickolay Goppen (3):
      dmaengine: bam_dma: move the control-word flag into a vendor range
      mtd: nand: qpic: use the bam_dma control-word preparation flag
      dmaengine: drop the DMA_PREP_CMD flag from the generic API

 Documentation/driver-api/dmaengine/provider.rst | 10 ----------
 drivers/dma/qcom/bam_dma.c                      |  3 ++-
 drivers/mtd/nand/qpic_common.c                  |  4 ++--
 include/linux/dma/qcom_bam_dma.h                | 13 +++++++++++++
 include/linux/dmaengine.h                       | 11 +++++++----
 5 files changed, 24 insertions(+), 17 deletions(-)
---
base-commit: 84abb955b1015477aa11a96e2f3ac1b938b77f48
change-id: 20261115-qcom-bam-dma-immediate-577133c77c2e

Best regards,
--  
Nickolay Goppen <setotau@mainlining.org>

