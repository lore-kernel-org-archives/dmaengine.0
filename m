Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879766;
	b=X7C946KMga4jIzrWZW7wsYjSOazwoUjU9Q+cNfN9jtPtIBJUcKPLd5e8q9ZGd+PWSPmm
	 aPs0TzXm8m+qZlP3D/6dDjmt6/9ihBuFFBTQrav9E8BeVOaVr5B5tyolG14FG6+z0icca
	 HHOZzB7Bg7zaV1ZoB59QXe98ahgd1ZMB5RJHMobFIlzgy7u9TKmDMC0Uivhny83rUtATs
	 N3uGF7BspL3B2H7NWpbCua9Srls+Eb0O8yOkjM3Bpsv1w6igH40DeSCXQk7+jm/jY3tYo
	 8542TZBUR5cJG5y27EVHOE4OmRtAoqD7MFVx/BXP2dagAM/Fhd3BbZ2/hKd1+d8pW3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FsxrzijzoObIgmXLFLbhzJA517InU2hij/jiwTJGtEI=;
	b=ShXey9JT9qtJnGt8sfM3LRjqNpKyuO4snIwwJBpHbg9ztKB3lNkd5pk25oWfLBMvfDh7
	 S6qrMmNQ5juB7ySRpHzVz9VzXl/sg1f0Lr/SQnaqLMZwccBHdarQ3lbIm19eW7gqlKkvk
	 sH/82HpP8nCHSMr/RUu7ZFFbrYSF/t2MVF4FagmsRyVpXrVMQ8pvnEqqnO89yyiPllSdA
	 p091X7YcmjuuukpUvTv9g/1jyXQIv9K2z2GVEv/ekfy+FQMsRyQHTdF8M+H7MAWs7UCNr
	 Buh2BFgndNHdFRRajJSXdA3fAJnu5WTj2srPGMns+u/bG8XQ87ZrEA3v2tzUNaQJa5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="om/aE4x6";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9A8606A31F
	for <dmaengine@vger.kernel.org>; Sat,  2 Jan 2027 08:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA9A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=om/aE4x6
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso3414485a91.1
        for <dmaengine@vger.kernel.org>; Sat, 02 Jan 2027 00:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798879765; x=1799484565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FsxrzijzoObIgmXLFLbhzJA517InU2hij/jiwTJGtEI=;
        b=om/aE4x68TmPsVaETC7NbeTgf3WZq1qBf06/9NbkP/2a7YgoLP0gsOVQvcF4n64Tw8
         J8o33jbM6+eLzK9XcfBAgzc8ocg8BR82Vfz/SJVhTqP19cfYaqCcAYVpPvwB0ODoYWVp
         pCKyjvI9ro+UqKnyAZbxowveGr7gvYKmlJNpftDhd7gdGHWQpwR0iq3fFEkcVCt1M3B4
         hn55QvfiWAoqpTlzNRH43N892p0nQnXtG9y3qBXZ5Aglc2kS967eU/AXVEGVlu/mWouL
         Le279bv+YM8dcFcbQlRFNZN3ZauMgig5ZIK7ssqcUf4secOhjbRkITn86l4WflFie3n8
         6sWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798879765; x=1799484565;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsxrzijzoObIgmXLFLbhzJA517InU2hij/jiwTJGtEI=;
        b=ZQS32dR5nr19jdWeU5Sb95bB7SxH8P/nbf3Qltpob4XsIKDnnfaK6rM524yMR5sLxb
         uTh6EkelJPliht+8cPEqCGaQNytuTr1KJMMNobeMuYXwOXO10p8k6yMaodY9QZ88vrcm
         t6pzBfsSH1SzsPC/QqPMvol/9QAsOC0+aV/X+br2ItinaHL55a7qOM/kJcRy+RcgphfY
         Uge/RDsHbrWIFWX9hgInIfTOniVCRnJxWvdOSd4y9wPiAcIF9u4AW51yQNmtearWbDJ+
         7A+MFAiwmp0n2qLLTvzXomoLm64aQ4mmSOrllby6rYKGN+WxEKBsHk9g2YgVGKZBNdk0
         Eykw==
X-Forwarded-Encrypted: i=1; AL+hErGJxRdY5w5JG/8rNJ2gnGOxsAFZleZYjo5e20TAwxIxjdFrmhcTeWJomHkSnPbfUGevXQUhggUNzJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAMSa9EkDozJ2m8rzRv1Qo282l7KsYNNwrNCw8ilRKuWa38q8r
	iJGhGm/+xxiKwl6Rl6PyaNv2TY+E+ON3G/SbEsP4lkJGJEll7juDoyWo
X-Gm-Gg: AZFdTZekv44TIiHo6C9D/KKFTRPa+B1KT45fTLNRhV2VEMwuK1vuVZTPyjHrBvIzQK5
	6a5O4vJpfoBxXb1FamJx+U41tb3p3KF+zz5qQrazqKDZ/McP/lxJ+utCARz8E6wm9dDYY5hy9QI
	/WPJTv1QAA4DoHmKtI8duYMdZIrV0eBO9oS9gZQN7QsAKQgSbzEj3F4570KWYcbByAttAE9JoS2
	o2/oRalgX87DWeNPsrcEHpW3TqILW/IZCRi1HOChe6D33MBENj/UcLGxn40f+wdY7/CxC1M/qOS
	Yr6ImaZvmgnx6I6XED89qBWNBHJ9q6M0tp2cEz4wF9PqtIgNiqlSZl+TgXfI52gwrBepEcEXn3W
	LRXCf4MAo5cZtHRB4eort9dCkg1JwxAc8BmV5kBi99EEg0dAs6jgji/CCP+PKvHKenMHkyCPR5q
	0jHSavqBczAH2ezchgEFR/oCHNoGJ9ZsPiQRfXoHZRXx34CsEF10ZfTOXU/oHBCrN5twrUOSfJX
	XP1uKrCVma6dGQVV6vdV3PdrfECCfeSAt/Ns/tO2esNkgIDOQWdZaCv/Q9IQ1X2yzc2gvJgj8Jz
	eUQ4SvO3CMVuuPA5iyhdoEKnw3h5zijvvQdbaXg5AFeH62E9A1EP4SM=
X-Received: by 2002:a17:90b:4ccb:b0:3b7:e613:3408 with SMTP id 98e67ed59e1d1-3bbbaed235amr23782471a91.4.1798879765011;
        Sat, 02 Jan 2027 00:49:25 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bd26279561sm8166763a91.11.2027.01.02.00.49.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:49:24 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org
Subject: [PATCH] dmaengine: mmp_pdma: Hold desc_lock while the channel is stopped
Date: Sat,  2 Jan 2027 16:49:21 +0800
Message-Id: <20270102084921.1814862-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

mmp_pdma_terminate_all() stops the physical channel and releases it
before holding the desc_lock. The tasklet of the channel does the same 
under the lock:

  CPU0 mmp_pdma_terminate_all()     CPU1 dma_do_tasklet()
  mmp_pdma_free_phy(chan)
    if (!pchan->phy)
                                    spin_lock_irqsave(&chan->desc_lock)
                                    start_pending_queue(chan)
                                      mmp_pdma_free_phy(chan)
                                        pchan->phy = NULL
    writel(0, pchan->phy->base + reg)
      -> NULL pointer dereference

Take the lock first, and set chan->idle before it is dropped.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: c8acd6aa6bed ("dmaengine: mmp-pdma support")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/dma/mmp_pdma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/mmp_pdma.c b/drivers/dma/mmp_pdma.c
--- a/drivers/dma/mmp_pdma.c
+++ b/drivers/dma/mmp_pdma.c
@@ -922,13 +922,13 @@ static int mmp_pdma_terminate_all(struct dma_chan *dchan)
 	if (!dchan)
 		return -EINVAL;
 
+	spin_lock_irqsave(&chan->desc_lock, flags);
 	disable_chan(chan->phy);
 	mmp_pdma_free_phy(chan);
-	spin_lock_irqsave(&chan->desc_lock, flags);
 	mmp_pdma_free_desc_list(chan, &chan->chain_pending);
 	mmp_pdma_free_desc_list(chan, &chan->chain_running);
-	spin_unlock_irqrestore(&chan->desc_lock, flags);
 	chan->idle = true;
+	spin_unlock_irqrestore(&chan->desc_lock, flags);
 
 	return 0;
 }
--
2.46.0
