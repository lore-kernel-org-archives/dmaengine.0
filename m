Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972584;
	b=05XFaF+Ur4EPTvYFASGlk7WFK/3g9pa7E3RJ6+CdX/caI5meZmPFjO4qUgHuFsLuh+bV
	 LqgjiP6e6QvPYSJr9/kzSHqF/ewDs7jIZs06s4IKL9fQloecN+FlH/XGgxa9XMK/dT/3N
	 p4f7EaRxLtV/klrBPv/wuzkx0ZYjy5CCZ8Eyl2n4+4MWW29Xwt8QJqRYk+txGc7CcryA7
	 XZSv/EOpKzs89D5POqh8hg/bd/ANBcJPFewlAOS+SpndCQivknx5gsPihrNpgQ+VRLOiN
	 zHA0cjTmMd7Tchlax1UHqbbIfXikuQgs2F5HKhbR1/CJ9Tp0NL9FslPLKTSL0VTxQAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cblGXJCVCpbkBfV3ZEd6KceoP2aJzZZEX+rIdDk10+E=;
	b=R3FrpBlXSUuHZlFNnhO6DsCmu/STHmNQtKcZmriY8gwuoMijajX06aDphDmOdJjiW/rl
	 YLUKaOnBnaH6OcWCvzfECHWGvUArJINj9cLuFv5KMY4R3YqbjZlN22OZsTabSB9GafZiN
	 zlBTlCI5effRORfKO2baY8QVb7hzsybV0WNugKshOmxLVDFtgTU8H6bUJ761AhHYNaQOU
	 xW8LtFLKLhjL7GDMGITcxusSpjdSYWizgul0jAuUy2KptODbFXGqN0xWpJUzmhirbPVll
	 ExRbeBrim6SP3dq0ZUOqt5wbIQBUkML+6sX1/PVEjGiCA4SgmTrwwBCexsLgefst1Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4ULb+oF;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4636606A31C
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 17:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4636606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4ULb+oF
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386b8f2f671so5616890eec.1
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 09:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795972583; x=1796577383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cblGXJCVCpbkBfV3ZEd6KceoP2aJzZZEX+rIdDk10+E=;
        b=G4ULb+oFbNW5aCK719vVr/eTegmyP6YM/6n4CQ+mEVeA/2BZcd0BqESdECxA9CMAGQ
         gp12Qb619CvEzotwk5dBHRsDEyqFOePgQHTUrJYtF250snua1SFSL/gk6mO6pQmoRGUY
         SC3zsql36QeZASlQurmTYJqCEC3pv6tshMXb6Z7LQ15/eCXIoi98OUyLrO4rtmaQFYMg
         rP/Ez2nCxug+OTIoiMuPFC5dd9ol11yJhtWREjtBJj7hQX+4WRHVTJKWzuo/6N9Wl8Oq
         ka7pUkjGLsMycbcLrRO0DErxS7L9/SDiaRfUOw8HJ5lvU50ZpiE4OHdzXk8gpmXKjH4j
         Ze9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795972583; x=1796577383;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cblGXJCVCpbkBfV3ZEd6KceoP2aJzZZEX+rIdDk10+E=;
        b=SEdy04u7n7DcZg73338t9BYHAyEGVv3FTtce5Pl/pTvFILGlr3XHCclDeSpbmtX1Xs
         RlrbZ9X46m3H+4LKlzdE1f7t3qAON7lbKtWxKXdro1AjymqH0XvmzuE8ZwqvsmW7/QDw
         jEq47KnOcoVEAZ/mnXRYhWdm+40Rhnj6ccNeDc1Po496evZuz64WxRMmZ7YMiM+x9Xo6
         VCxWkm2WCvNaDa2e4w9manIx/q9jtUY3kj6Uvwg9tPK/yOzOUarBE3fdz7fG8eqEb6EE
         tz7RyxtJedoATz6LTY43mVDYgW0kZAnrP5qGQ7JgtRvRdJLQ/5BpbD/8RvBz1DjLT+yR
         PVlA==
X-Forwarded-Encrypted: i=1; AL+hErFSEc2qr4mMEsbSl3xKzLyQVK3//80Ea9nnx1AlD0l4dL6bBQPCy8Y8SGnxFB29XPx9JncufCfHCBA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Id7Y2yghN9DsXDR1TDhGzplRatF1qtgXVDv2kGtJ9hrLxwS2s
	IeuPLrrqlm20/d8S5bUxEMfulsHXXkGssz/67FLfQNsxKjavTZTZ96aK
X-Gm-Gg: AZFdTZflG+S+FSSfGkULoCSvdWY4AMkJfvt6vjKZP5brlQEGS30B6J2gKUpmaJyl1u4
	jK8LzVtujLaETA+Fuv6P43IPiCz/+r4q/CFrfBgj+JkKAXs89v1NBBBHOuvtZvXKA6EdFF/wtn/
	UrwysQfDSGOpOMDcMhv7kxjmaGY2InI+EnM82cI8bIjQm1Jg+r6b+QU2vbXxDZwcmco4L6FZdFR
	kBCcqyurk0jIKHpw/zF0BRrH5g5Yy8hFPA1AOvtYrRiZUaPbxetlTQnWNo1C4c33uWS3DX7osuZ
	hFMtMfJklG9YOJMNCqYhd2F822IcD8Mrrs0/QFBb042oOckG1C7PO1JExAispZDtzQ4NMsML2Dn
	5akmE9nyzsDhwxt8MfIYtPsf/69VOOdS0bY4IULTswX+ZwyEEEpMpkdYy+d9zBHEl34506WkjFM
	5IFP6k1VsVLi7EdsRcJxbCMO9mpvma3lS0I2evhBZn6wRKpIw7gSTGre9C++Vr+KTFmRqIA+wAf
	BZwXP7DtWt+cKbnThj5i8N7RxAAAA78ioPdFPBfmO9wm03HwFN9RMf9nFUBCqCfUoaRt58OZpdP
	Zzr7/ehpfm4R6mTscOH0KxxvCsqQRQcLCl8++d++R4mm0jc3E8M6cMcV9JxmQSmrqbgm
X-Received: by 2002:a05:7300:430a:b0:379:7bb6:9c4b with SMTP id 5a478bee46e88-385717083eamr37465295eec.39.1795972583053;
        Sun, 29 Nov 2026 09:16:23 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm16866080eec.12.2026.11.29.09.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:16:22 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: =?UTF-8?q?Am=C3=A9lie=20Delaunay?= <amelie.delaunay@foss.st.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dmaengine: stm32-dma: drop the runtime PM reference when suspend is refused
Date: Mon, 30 Nov 2026 00:16:16 +0700
Message-Id: <20261129171616.487312-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

stm32_dma_pm_suspend() returns -EBUSY when a channel is still enabled,
without dropping the runtime PM reference it took, so the controller
stays runtime resumed.

Call pm_runtime_put_sync() before returning -EBUSY.

Fixes: 05f8740a0e6f ("dmaengine: stm32-dma: add suspend/resume power management support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/dma/stm32/stm32-dma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/stm32/stm32-dma.c b/drivers/dma/stm32/stm32-dma.c
index ba8121d37f51..5e1bf8cdedb3 100644
--- a/drivers/dma/stm32/stm32-dma.c
+++ b/drivers/dma/stm32/stm32-dma.c
@@ -1738,6 +1738,7 @@ static int stm32_dma_pm_suspend(struct device *dev)
 		scr = stm32_dma_read(dmadev, STM32_DMA_SCR(id));
 		if (scr & STM32_DMA_SCR_EN) {
 			dev_warn(dev, "Suspend is prevented by Chan %i\n", id);
+			pm_runtime_put_sync(dev);
 			return -EBUSY;
 		}
 	}
-- 
2.25.1

