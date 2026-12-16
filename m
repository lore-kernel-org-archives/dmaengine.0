Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405175;
	b=Zpj1kKGao0hM8Rzr8KbfxR5nlxxwarNlfpq6L9e6XyIeuQdBZkfTQjfCEe/qONpU5MdB
	 ddlPSe9MdmX8CiqKiFNc9RTrTk/V89vg5eR8wOvCC7wHPlx5iYHtk3Ywf6dMfQLNL0tzl
	 lJ5DYNk/sNvRhWv04Yy5E3A0NwOxexzNTJRpoNzYK59WiCzO+Q4at6yI6aEyPPvfLE1vE
	 fWws1k4Ju+XF81phnA+RVKSDYkkguwIypj8pD1mZcuI/pyHmLE3TeVW0IhX+VvM3qAHfD
	 J3GvSLHiPeuivnQDsqp6ZOu+XC7HThl0do8T2a36cq/rv7grQJFW2KkUtXXHxlwH53A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=YtDIvUBaIyV1PBojPyYc5ZYM1OgXJF9FR2K2b9KdT2o=;
	b=KjA39OGoTHg4iN15QHignckt9RxeDZOKqIWOxIbwM41u9CydKQES4KfeF6fxiV7lDWB8
	 8Db3FXaUfijnJkvMVepZzWFRxe8xVR7U76hmfErUQPwbd2eZT7AYp8smMJRFij34x7PrU
	 /Azi852g7wcitYTpCkNo8Mm9Zzvki0cQXtqkkqLs74vAmpylT986cKK1tjYDGhI13Drf0
	 QL7+N9z9oEepyaIFJAxaIWef5G1oTRy9azIdXGr1xW+gMArbqGmqSS1MDALWbmAjyhjHP
	 56L1YOS35MmauMq9FsIbvtqY1X9bPsHJJVEzpJPx+T5qO9Sb8rVPCgCxVRKdL0e2zyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHo8RWUd;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05178606A31D
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 07:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05178606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHo8RWUd
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2115897c88.1
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 23:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405174; x=1798009974; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YtDIvUBaIyV1PBojPyYc5ZYM1OgXJF9FR2K2b9KdT2o=;
        b=PHo8RWUdx86U/oq3StCRQ3gXummc0mloEjjYi+O+597/dhUqJO/YF1AMirKd0+IeEe
         l+SDglnetrvGuISnJaLqwyZf6sUWIrJTmb7wA4Jb2Tnrg9HViSi1Ly38EcVu9JXQXAL5
         AasXvJCkrWogXajBCrTjszGM6ejJPzf/oQGbtZblYWU54/W8JklBGiy6ckcTbRcQNSmD
         83xAE+kFR0J3wk7RCoH5D8v3JQ1IIbTmOith7kIcF+JqL47KBqz+pWNeTPBrKTxyrGOP
         i1rhTLrtVHRUotjPO5Z4pIgDBWolHw7M3GY0jSSE979/ac+jIOXzcijnw/ZunNAhv/Cw
         vj1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405174; x=1798009974;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YtDIvUBaIyV1PBojPyYc5ZYM1OgXJF9FR2K2b9KdT2o=;
        b=pceGEVxK95iT32lSmmPcNF3DvsOgQP2Zlk4IqzFnShSR279FnwFvO3S9jwNDVRHbyx
         UOqDsKY9Pjk6bHZUy4d+jXLvInSMW33+h+m/il/ZdVHhH4wCuaHhTaMDbV/naIp0z/09
         xWxBUfFMJkcNXpKfSgVQEIZTupnmDZMZFP0MRylCKJKlX4pKilaYILVYuOH98nRXjnxP
         8WOKCDu71TlXde6OGcu6TO5udGTYb9ushAAvEEKoVXLSbkD25s5DUBROZ20TosSMrHta
         koLtXXaPA4NyC3GQ588UKzqJF0U6OTkqBHCbXnW+czUe/S83BbWkYB9p7P59SrglBi8B
         YvPw==
X-Gm-Message-State: AB4q+uHJ9uiLxa6i/aMPo5Ca7WbcZCRxIs/QOVeMbzRPPaxgC2pNcIt4
	w6Kmv+4Gav0JB6B6fvnQUfSz1LpmifAIenC9DQcC7Wd8RS8Mma0aH5X4
X-Gm-Gg: AZFdTZeCXi2hHqRoTTTOlIPZJ/1tpeEXeqBgLz3tFBIFt9VRtWoVBjVzXzn4TMYbK+2
	2lmy9teiM2SLDQIlRD+BKeE+RBbVpQ4VdvtSw5JxSwC0/A8uu/5vBtbAyhkhCJVDUAKWTUo8UDb
	cxohXecqZQMFBN64BUa+hOcNlmADSzX7hh8SkctRbdgeLfEXLk9JAGSkcW4CJCWBENNjCWhqe/A
	XBvYVZ0dsQmohAERaLWQaS7hX4gAcOchZfieSv5dSIwsBG00IkWX+JVGk+COwmIjI3v8KZBHXS4
	xo/rplBiGf8TA7PDs8e4tb90TCIbhQjezVXWcpd5q1gZe4kYlH2AFml5jUM8iyZocjn86TxOgbQ
	DorO11+Z6of55Dy2YVKAIdP7K2XTk22MvIWLhlwyymgJKJM4EkD5I5JDv7WCi62k+48pep0k9Ji
	ABlLIDkSN9MmPKAhP9WBI4z0BVh2I2DCUjZlwujnibPmCSzvtGAoiy2Eo2hrQLltwuYQfenoKe9
	CeOcKSbnlcqdWUDj50y9DFgWksEYhOiMDEGpLgNxOUdDNllpvkGkjbHB0/255+hklvL2V93IF0u
	6PKUDM6l2HQeYXJYO6XCT33pS7sKXREy/tptUWvuB1AXmd9YCktnAxMiK+wgA/8iVQ==
X-Received: by 2002:a05:7022:b18f:20b0:1b3:abd2:2eb2 with SMTP id a92af1059eb24-1b85744b317mr1877900c88.10.1797405174046;
        Tue, 15 Dec 2026 23:12:54 -0800 (PST)
Received: from guoguo-lecoo.lan ([2a09:bac5:55f0:1d0f::2e5:65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm9096844c88.2.2026.12.15.23.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:12:53 -0800 (PST)
From: Chuanhong Guo <gch981213@gmail.com>
Date: Wed, 16 Dec 2026 15:12:47 +0800
Subject: [PATCH] dmaengine: dw-axi-dmac: use dev_dbg() when apb_regs is
 absent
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
Message-Id: <20261216-dw-axi-dmac-apb-regs-dbg-v1-1-9810e9825856@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MSwrDMAwFwKuIt44gdoMXvkrpQrEUV4t8sKENh
 Ny90DnAXOjW3DoyXWj28e77hkxhIJS3bNXYFZkQx5hCDIn1y3I66yqF5Zi5We2sc+VpGXUSS1r
 0gYFwNFv8/NfP133/AOjYaY9qAAAA
X-Change-ID: 20261216-dw-axi-dmac-apb-regs-dbg-4f0d4ae6dcd3
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sia Jee Heng <jee.heng.sia@intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: dmaengine@vger.kernel.org, Chuanhong Guo <gch981213@gmail.com>
X-Mailer: b4 0.14.3

The APB handshake registers (chip->apb_regs) are only present on
platforms with AXI_DMA_FLAG_HAS_APB_REGS (currently Intel KeemBay).
However, dw_axi_dma_set_hw_channel() is called unconditionally during
cyclic/slave transfer preparation and channel termination on all
platforms.

On platforms without apb_regs (such as Sophgo CV1800B/SG2002 and generic
snps,axi-dma-1.01a implementations), this spams the kernel log with
"apb_regs not initialized" errors on every peripheral DMA transfer.

Downgrade the message to dev_dbg() to match dw_axi_dma_set_byte_halfword().

Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 940b196b69d1..e7dd1e452b5e 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -576,7 +576,7 @@ static void dw_axi_dma_set_hw_channel(struct axi_dma_chan *chan, bool set)
 	unsigned long reg_value, val;
 
 	if (!chip->apb_regs) {
-		dev_err(chip->dev, "apb_regs not initialized\n");
+		dev_dbg(chip->dev, "apb_regs not initialized\n");
 		return;
 	}
 

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-dw-axi-dmac-apb-regs-dbg-4f0d4ae6dcd3

Best regards,
-- 
Chuanhong Guo <gch981213@gmail.com>

