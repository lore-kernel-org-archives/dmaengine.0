Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730028;
	b=JCZc0HdgyJN9n9hUNSR6rQGLsPgvxw54EXWIgnUOy7uNZI73b5baNLSy6JiISFFgVEmZ
	 IdtRNWN/HVD9SaqHBDhzGiEyEJbNiQfRDBDfy8ODWTeax/0NglNh4NihTi606IDmjPECk
	 N6ZCXA/ToRrdx09WWO2KZwAVmtoL/S51blPkH5qSCMJ6Jas53e6VTj7ApjOwKL0EAFzKM
	 yO34tfDLIFcRZFWM9ROIZ9loo4hNLLfwECmim+S9816eUx0+8+DYRo2JTatCnmBx4FDGU
	 ymp+8m6QM8L/4Kaf/W0rAoWDqZthouJT7vq8ad/NAuuoxUcV7zD8w8LjNDrnhrVdmjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
	b=3SY6hYYjvs1DEjiYSlxX1LJep8wJUaOS1+Rx///FlVlFs8NFtFWnxTVBpOn6d7j1pw8h
	 AIHbRzgWz2FqvVeHY5Nsu/G2FV1uJ6iiwKwxqybKZrMoXj895I05eariLokaJ1Wc58cou
	 zjWW1bejERi8u6SRh1lWzsiemXRfh4r84tbLQ3mszxUcNkcNkgOJu7OQRZqlQhlFv7+jU
	 3TUY+7aAZ4SA8Da00BoQZPnbpf2aQZPuIe/kEN3agOYOYaa0kOJSMrFnj7qF+QDcSt6Vm
	 nmNOtW3zGtxyPShcHSQedCdU90o1X8L3WAiQ8NB/keFiE2nUr3akNMnGvWPEU0UpBMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cukEirHD;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0435060A260A
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0435060A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cukEirHD
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-7324cbf4783so61474eaf.2
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730027; x=1798334827; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=cukEirHDyrtVSbxMnA0wbA/Dbg89rl6ZD7QxTxfU5SslahbRKQFFtE9/WOb79Nfgs0
         MTXKCnHuUeZS2eLhbfy4ITb2kJ/cQJVQGNWy1EX847sd/+3MhcKfGgZJyBEtbjsi99Hm
         G5DYfT95nA5li4pfVPymHXaI1G6VAp3m2ss4UOujFXUiJaWSayZBnPbX9nG8EbwlqBSw
         UXZLOq7uS0Y+KxCF377tnXQZ1AjcshSeb/1Sa5lTZCJLUktMrIMjjdtAQbhuX+3notE+
         Fv54XnWEx+C/bCNP1RQJcICg88kcNyCOuwP/ZkJy3Lu47g7/IFRyorSlcdW+IBR/QUmw
         dp8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730027; x=1798334827;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=EXd7J4O6i377GouD576YU1DRjNWh9GRhGOLq0LmBlIW7urfjP0v3I43A+xGfVkE4aR
         qsKDl14JwuyCVpsLd9NYiwwKTo8clgDFEMmNCY4oZ6uMCWub8TvJ59xVB5Cx+WA36IJY
         FKw916nyQefyXhgS/c37OYXKYhGAuQKme6klHiqcl+okGorr9IVrL3QCo4qGBgyrSEvg
         nznOs1cnC8YP7Vu95r465wljVblCQsLv20BU3h4BuhLiveYFJGUapaJW+6ZknhPpWHHo
         SSg0t52dHjv+my0EgP42oMGHGtUGUG7uHQiR/uAnOHIK80HCzQ9n50wmzVVXDRIke2vp
         lQWQ==
X-Forwarded-Encrypted: i=1; AL+hErGbBCN285vR63u3HVdhQG2M1FDHvHHeiYKBOBj7quSmLo5WLZDLO0OJI4JrDb5rr1ZUn3JcXVXRZDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uExnLvpr0bEIUAiwZsbMbektFfCZu/quY/Jj8yA972uP6bOS1z8
	J5nyGH43pu3oMW/kx+Q3jdyKs9P/ue9VtJrUkhJ+z5ZlMv+oXlnBvx+OxD/zKaav2xI=
X-Gm-Gg: AZFdTZdCE1r6gW413ln6uHZYSzOrq+r3gofTatFAs3cgNxY6TcEDWFwEKv4eEsAcjYC
	+0J9RjQC7pOK1YFyKlFqCgPrT3slHRnSJ6NaHN0e4WBbNHc2hhpExVQUCWcJzBmKInYITaxUwpA
	tlsGsbpVrvTsBADsHfqvRtqkGJRGo1hHkBqvZ23XFy9IkjRiI9SxmEpNfcNrf70J08GR9xwZw+T
	oBKcLDDwXxLvCKDLY3yGaUhnBhXzqiJRg9Go6hZY0EydDKiymrNFYwSP+3HXJViLa+p3oIBxJLN
	BcezmUaVEO46RMD4LUaesAzwjJdphcIB/fF0uMSPQV9AtH+5PSQYXJrLIn2/HwXzCPP0sRQ58hq
	/hR7bXZcarPyQwgYUOPL0npLLYS9eVYK653pVg0S1KHOg/L29BkUAClVCpvtSfxl9D4nyoP55cC
	t9lelgejmxLw3x2RqMGLgg223RY0WpiR5CZUTDXhBj8CBRk2TZDM2Tnqqw5X32+5hla9zW3gFgL
	3JcL3666K9Y0QkmvBsN2NO6HV+FtDm3DOhcchyhGpiBqed8mfiqJTRjx7T0dYxwFmSkSD6udD2c
	tBAGCyDN9s/tHmUQ2pqCTxwEEC9ZHWwBLqOuH/wuQGqj8yhBDStNAVISMh3sbwaNcY93vCG5zJc
	w+0UYzHXm22TKLqhrj2a9DoAyo++gsT4cgi/tshjh/KNo+unJdHCROtgWvH/igi79lMWRBD8a58
	cJE0xFeccQpPSx2YHOSaLYPen44am9eK9ulw+fip8FrKGuAlFq52Zhs+cP61SAk9UcDq5b1eOgI
	A8J
X-Received: by 2002:a05:6820:a64b:20b0:729:a3d3:96cf with SMTP id 006d021491bc7-72eccb2890emr1445576eaf.62.1797730026975;
        Sat, 19 Dec 2026 17:27:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:20 -0700
Subject: [PATCH v6 11/16] dmaengine: virt-dma: share the DMAengine
 synchronization callback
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-11-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.li@oss.nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>
X-Mailer: b4 0.17-dev

Several virt-dma drivers implement device_synchronize with a wrapper that
only converts the DMA channel and calls vchan_synchronize(). Provide
vchan_dma_synchronize() with the DMAengine callback signature so these
drivers can assign it directly.

Use it in the next patch to wait for sun6i callbacks after stopping the
channel and preventing further completions.

Suggested-by: Frank Li <Frank.li@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com> # hsu, idma64, virt-dma
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com> # stm32, virt-dma
Reviewed-by: Keguang Zhang <keguang.zhang@gmail.com> # loongson1, virt-dma
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..6329c58f285a 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -250,4 +250,19 @@ static inline void vchan_synchronize(struct virt_dma_chan *vc)
 	vchan_dma_desc_free_list(vc, &head);
 }
 
+/**
+ * vchan_dma_synchronize - DMAengine callback to synchronize a virtual channel
+ * @chan: DMA channel to synchronize
+ *
+ * Use as device_synchronize when device_terminate_all has stopped the channel
+ * and prevented new callbacks from being scheduled. This waits for callbacks
+ * and frees terminated descriptors through vchan_synchronize().
+ *
+ * Context: non-atomic context, with no locks held that callbacks need.
+ */
+static inline void vchan_dma_synchronize(struct dma_chan *chan)
+{
+	vchan_synchronize(to_virt_chan(chan));
+}
+
 #endif

-- 
2.53.0

