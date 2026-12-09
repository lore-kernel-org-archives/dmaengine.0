Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841622;
	b=PaXJ2iAKCANkeXiw/XASrah/yLOQ/gJ9Tiu7ptm03pm4SdWPGnMO3zQnc/r/dEfNfCcb
	 x69NqIPoCCHqkY2MemGN3xSZA2ObSfV5FDcMGYuT959KmzsvcRRn+bzh1b/Z0VPNSoHPW
	 IpPSNWFs0rsx1VkMJ7XRJuGgNQZ2HyAxLuEl8R6DLqt8p8tL/PVGRCK86msBtj0vDzZ6E
	 Sf6hlBUCZ65jaEMRvDQRRMRiKmz6qxv8eh9sGlB0OOnfGGTB6Qdnp7G8Zzi6YlU2ChaZs
	 C7WuAq+dFWgnj7vHgnj1w5u655WAs8v9rKi+YLS3gzqXtY0/iNRMnTZcaRhk/4WpjxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841622;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5/kBbC/R7DKn7CbPLtGEC7BU+CJMb/TXvW2G1E30Fs4=;
	b=Fv0yaFdMGN7+HAzoHsWDU384vYa/8rb7p0GOF1sgcRKuAato2sJlIuMAgNkeEut/b13T
	 gxhGk4x8XZdvJt2aw251iTmOZwhKs3JFLD42t4hV/nMRdnWvzcf5AgouQGqrlE6pcPMyb
	 fp2glvEopngnFmlLXuHCUeAmb1l0Bi0fESF1q3AwNsPc3hEIeiOMUM6LcZrSe/LQN45oh
	 u0tymgDhhUzKCJ8Hjty7cW4wAcIA7c0yxOyCfqGLoKgg+HLsiYD7GxvNhULZUFrP2nP2M
	 tqhxAXyLjU6EPcUJaj97NiZsWASptS6AnZole78TxJaw9BX8GscJr6bFkYKgLkh6K/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ISPQSAOq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4gTMfPi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8969606A32F
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 18:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8969606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ISPQSAOq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4gTMfPi
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9XgR3135545
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 18:40:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5/kBbC/R7DKn7CbPLtGEC7BU+CJMb/TXvW2G1E30Fs4=; b=ISPQSAOqElsHB7rN
	NrjMhVA5NTTgPp9oONnM1Af79ufl1/4DtQ887pqL6fTu6htKZtkgFOKss3OZAK5s
	luBNUPPM08KeJNYVeluBdg+x2fNnwYfJOOYd/H5Ud6TeIbwui5Yyop+wiGw7TYw7
	JClOOUlmfv//3NiciixhkgwOEEBIEg8EfzrgKUA9omK6TuWcCZD5uPtmVRzL1uzB
	F2NPu2WQ0GgRvi2ER+WC8DtC8dH0b4K5G1FLATlcNLQO6UCh7c36yVAl8cJ5KsjW
	DDtiBkExpU7sYDx+7UU7NJf2/ZTZSXkqK3F29Ng5A47NymA6w+WRkd6gfiK7sYyf
	t3ke0A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb520gx3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 18:40:20 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so1029657b3a.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 10:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841620; x=1797446420; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5/kBbC/R7DKn7CbPLtGEC7BU+CJMb/TXvW2G1E30Fs4=;
        b=B4gTMfPiafKlC4GxF5HgNVhSFYvtWRxgONZ+k1vmW+sh7zGRacct6XpCtqEXPpZfVr
         /zeWSoUVcxPQuMwDcL9HAX0UQUFY+y/lhdJSW5fBwTBjITMW0C9Q55JyvGq9MusFOtXx
         x9VWZ5hGuxVaprWYlLtJESkmqj9UzWaMdW485iCCkzQr8r5WQK9nLXZLIIHHh82I254d
         kKBIYH42C5C1Z2ALNxmKvorNMj3ktjf+E8lphYhQqnffpBaXO6A7TvU3gOWtd/O/A5R/
         2L7f0hwjB4kYMJxtcauB29VUAcyuRzkrWcw9qp6fMs91bq6KZnz1LE6NGnEKcf3Lr4WJ
         9fEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841620; x=1797446420;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5/kBbC/R7DKn7CbPLtGEC7BU+CJMb/TXvW2G1E30Fs4=;
        b=CpzpGbCg6vV4UvngdJ5MBPJ0/o9JIhyc/Xe4a/TvtqM6Zozsyn+6BIb0BCvSbfymut
         msh65KMRmk0q2Zf8gb4/gRnMF3uHr0gXWGmHBv7eVFPun6t7CQVi1hxtQQdfyopjfh+h
         P4+2gJVrYiq9wn97N1impaETby3SVlRdvHpYC4QpKs29qKotuULAKuLp6kZMZRpavNCM
         4Omesa0UQ1RUroWZ/YaRWiM4ayKgKQjC46pNIs/09E4cKh8OnZ3xbDQaiA0BlRiclWDm
         N1ZUT0ETYC5lcd5Lp8z6sMfxqwfBJ0JA/HUoYoi+Rp61XKEVzhLpBvtsN4YvThkOWrd+
         JydA==
X-Forwarded-Encrypted: i=1; AL+hErFQYoCmKcZseW0xrJCSBHcv7hyFPDOlzq1ewWZy7BYcpCGnnnBNbIP+jX9+po+giKyIkS1R7ouv9PY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5/yktNwVaLmKxhf2CxWHaelRGkvj2+pEsJjV3eFCA+y7Q2/VM
	FY4Q/Q+DpIGdIto03V4+08wYA6ZSMC2Ays1HdwNsjPYJzQZOQIAE9yEU5NTKaMqh25j90SGmef1
	J+Mmo77cK6tGdZb5pxGlsqm7ktcaIwImhZWy32xlFPwiP/L4CJ9nhtN+UPEFNuLo=
X-Gm-Gg: AZFdTZecAEVy6daJzHrnS+kjRWgbeC1ugUutCR9BvZdxLsZqhngX9OqF6BORCOoJRI2
	IkYwWc7iWROlHlIRY0MRh27yq+65IMWBNE3H26ldwOhICk4dcR6Nb4rYq7LbOdADoarg8K0+2qo
	rvlFZKayukaMW6/n4mwJSc50xomPRhS4cu0uCdGRg80oVM8efB3H7s1dSWwAgocjFF7Y8oFqXKG
	55wlswokR93KAnwoM5w0rUgyQzbBxegeHthSPaqyvaHPceR/qutmQs1XYlctoXoo3nOOKyWslIA
	MIK3Q3PvZfelJAS1WRSykfQjbnD3u8p/7domP5rAruhd6IYuqlomxG8V0Gii+sEh3LF2jZNkzkd
	+VurFlT7UhJadFwBTpR8sMIwB6w2hroeJj/13z6Fg1a2tavtcSsJc0M9QYvITtZc05ncCqJF2kJ
	HDjmdDCZmTJnH+uXt/LWgkTgd2/v9xU97BFET8WbOzFsBDjg==
X-Received: by 2002:a05:6a00:140b:b0:8e1:4377:87ec with SMTP id d2e1a72fcca58-8e4ff5dee31mr4176363b3a.27.1796841619577;
        Wed, 09 Dec 2026 10:40:19 -0800 (PST)
X-Received: by 2002:a05:6a00:140b:b0:8e1:4377:87ec with SMTP id d2e1a72fcca58-8e4ff5dee31mr4176326b3a.27.1796841618938;
        Wed, 09 Dec 2026 10:40:18 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:18 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 02:39:31 +0800
Subject: [PATCH v2 3/8] dmaengine: qcom: bam: Initialize idle pipes from
 slave config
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
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-3-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841602; l=7291;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=IEm3XAr7has+r3CcKTJGavsG8GhT9sQTDf98AE9h3O0=;
 b=g0caE6vgeECyH2XNiNbCM07pVOwxanBIANLln1oXGGL6DOiCNsLSoMNmH1qLTucf+pJqq3Mhp
 caTsGKcihnhCvySsnWReGQPLKVXCwHB0qHYbKQCIHjTL2fVpde4bnsy
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-GUID: jCsgtVsSum5b2ry7cZvkJgpZaY96HM5M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX2RLszpdOYkI5
 jg8+K7VMCb4G3awbLjv9hCp8WgxDNj6e36dmgF9hhGKm9ub6rC6TfdemcZqEBqlo3LAh2/dxl0g
 sI1kS2Y1h/tuzSB+S8dUOjJU7APtzi75UJJ+MWv5wqFf6z4LaBYuk9DhWLBGAVHgBqYGWorjBa3
 OeUgU5GEs2j74YBXIKmTDUeCXmlbLU141bbIMrBgyDadvMi6Ya5WblV87s9gguUGGr60j+JFF2R
 fKluHYlgo3xCqcP+gbalcRo/J0Z1zIv95xS7s4SY3cqXa4255Tl8bprs3n1rvCMPi2Tnf5vrCP2
 oAzXDxn39p0DZfXigqtfZNarOtCv2kb2TFWpZgT/VdoNy8Q2K1J0ArvtroUdVnD18vQ3n+BNA31
 OZSDMP6gpgZGDulf9zlZHmkyev3oYYRHUdCo1B/aytxZfVMW3QFI8jXekeiNe78T1avyilXIr0x
 DaQo1/6N8Bk6ZupzfkQ==
X-Proofpoint-ORIG-GUID: jCsgtVsSum5b2ry7cZvkJgpZaY96HM5M
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19a094 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=gFbwwxaJVrQrICySZmcA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX25yZ/DgoGMwJ
 vkQLgmMj9dC4+Cxexs9WHX1aFUf5gSP60zSLpgOUqQJug3jAueBaOjRR+zboanPAAgdih1RTWMH
 CqilM7xXCtFGVMg8kO0u0Y7BluRRK74=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090070

The first issue_pending() call initializes a BAM pipe before advertising
its descriptors. Crypto6 needs pipe initialization before peripheral
configuration, while data descriptors must only be advertised after
that configuration. A client cannot satisfy both requirements through
issue_pending() alone.

Add an optional peripheral configuration that initializes an allocated,
idle pipe without advertising data. Require sleepable context, validate
the requested direction and reject busy or incompatible pipe state.
Take the runtime PM reference outside the channel spinlock and release
it after configuration. Consume the optional configuration synchronously
rather than retaining the caller's storage.

Clients that do not request early initialization retain the existing
behavior. The following QCE change uses this option for Crypto6.

Prepared with assistance from OpenAI Codex.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c       | 94 +++++++++++++++++++++++++++++++---------
 include/linux/dma/qcom_bam_dma.h |  8 ++++
 2 files changed, 82 insertions(+), 20 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index d8d99797c898cbdf052e29189249987e941c787d..b0f0b6135a06a4afd37ae0793ac5ca6e1355191d 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -394,6 +394,8 @@ struct bam_chan {
 	unsigned short head;		/* start of active descriptor entries */
 	unsigned short tail;		/* end of active descriptor entries */
 
+	bool config_initialized;		/* direction fixed by slave config */
+	enum dma_transfer_direction config_direction;
 	unsigned int initialized;	/* is the channel hw initialized? */
 	unsigned int paused;		/* is the channel paused? */
 	unsigned int reconfigure;	/* new slave config? */
@@ -629,6 +631,7 @@ static void bam_free_chan(struct dma_chan *chan)
 	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
 		bam_reset_channel(bchan);
 		bchan->fifo_size = BAM_FIFO_SIZE;
+		bchan->config_initialized = false;
 	}
 
 	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
@@ -655,45 +658,92 @@ static void bam_free_chan(struct dma_chan *chan)
 	pm_runtime_put_autosuspend(bdev->dev);
 }
 
+static int bam_configure_channel(struct bam_chan *bchan,
+				 struct dma_slave_config *cfg,
+				 const struct bam_fifo_config *fifo)
+{
+	unsigned int size = fifo && fifo->desc_fifo_size ?
+			    fifo->desc_fifo_size : bchan->fifo_size;
+	bool initialize = fifo && fifo->initialize;
+
+	lockdep_assert_held(&bchan->vc.lock);
+
+	if (size != bchan->fifo_size &&
+	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
+	     !list_empty(&bchan->vc.desc_issued) ||
+	     !list_empty(&bchan->vc.desc_submitted)))
+		return -EBUSY;
+	if (initialize) {
+		if (!bchan->fifo_virt)
+			return -ENXIO;
+		if (bchan->paused || bchan->head != bchan->tail ||
+		    !list_empty(&bchan->desc_list) ||
+		    !list_empty(&bchan->vc.desc_allocated) ||
+		    !list_empty(&bchan->vc.desc_issued) ||
+		    !list_empty(&bchan->vc.desc_submitted))
+			return -EBUSY;
+		if (bchan->initialized &&
+		    (!bchan->config_initialized ||
+		     bchan->config_direction != fifo->direction))
+			return -EBUSY;
+	}
+
+	memcpy(&bchan->slave, cfg, sizeof(*cfg));
+	bchan->slave.peripheral_config = NULL;
+	bchan->slave.peripheral_size = 0;
+	bchan->fifo_size = size;
+	bchan->reconfigure = 1;
+	if (initialize) {
+		if (!bchan->initialized)
+			bam_chan_init_hw(bchan, fifo->direction);
+		bchan->config_initialized = true;
+		bchan->config_direction = fifo->direction;
+	}
+
+	return 0;
+}
+
 /**
  * bam_slave_config - set slave configuration for channel
  * @chan: dma channel
  * @cfg: slave configuration
  *
- * Sets slave configuration for channel
- *
+ * An optional peripheral configuration can initialize an idle pipe before
+ * the peripheral is programmed. No descriptor is advertised to hardware.
  */
 static int bam_slave_config(struct dma_chan *chan,
 			    struct dma_slave_config *cfg)
 {
 	const struct bam_fifo_config *fifo = cfg->peripheral_config;
 	struct bam_chan *bchan = to_bam_chan(chan);
-	unsigned int fifo_size;
+	bool initialize;
+	int ret;
 
 	if (fifo && cfg->peripheral_size != sizeof(*fifo))
 		return -EINVAL;
+	initialize = fifo && fifo->initialize;
 	if (fifo && fifo->desc_fifo_size &&
 	    fifo->desc_fifo_size != SZ_512 && fifo->desc_fifo_size != SZ_4K)
 		return -EINVAL;
+	if (initialize && fifo->direction != DMA_MEM_TO_DEV &&
+	    fifo->direction != DMA_DEV_TO_MEM)
+		return -EINVAL;
 
-	guard(spinlock_irqsave)(&bchan->vc.lock);
-
-	fifo_size = fifo && fifo->desc_fifo_size ? fifo->desc_fifo_size :
-		    bchan->fifo_size;
-	if (fifo_size != bchan->fifo_size &&
-	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
-	     !list_empty(&bchan->vc.desc_issued) ||
-	     !list_empty(&bchan->vc.desc_submitted)))
-		return -EBUSY;
-
-	memcpy(&bchan->slave, cfg, sizeof(*cfg));
-	/* Do not retain the caller's peripheral configuration storage. */
-	bchan->slave.peripheral_config = NULL;
-	bchan->slave.peripheral_size = 0;
-	bchan->fifo_size = fifo_size;
-	bchan->reconfigure = 1;
+	if (initialize) {
+		ret = pm_runtime_resume_and_get(bchan->bdev->dev);
+		if (ret < 0)
+			return ret;
+	}
+	{
+		guard(spinlock_irqsave)(&bchan->vc.lock);
+		ret = bam_configure_channel(bchan, cfg, fifo);
+	}
+	if (initialize) {
+		pm_runtime_mark_last_busy(bchan->bdev->dev);
+		pm_runtime_put_autosuspend(bchan->bdev->dev);
+	}
 
-	return 0;
+	return ret;
 }
 
 /**
@@ -724,6 +774,10 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 		return NULL;
 	}
 
+	if (bchan->config_initialized &&
+	    direction != bchan->config_direction)
+		return NULL;
+
 	/* allocate enough room to accommodate the number of entries */
 	num_alloc = sg_nents_for_dma(sgl, sg_len, BAM_FIFO_SIZE);
 	async_desc = kzalloc_flex(*async_desc, desc, num_alloc, GFP_NOWAIT);
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index 32a321ca0043e3914aae625113bdcacade3f3f82..7614320b3cf6276d67f36f308a9388258cf33771 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -41,12 +41,20 @@ enum bam_command_type {
  * struct bam_fifo_config - Per-channel descriptor FIFO configuration
  * @desc_fifo_size: FIFO size in bytes, either 512 or 4096. Zero keeps the
  *                 current size. Configure before initializing the channel.
+ * @initialize: enable an idle pipe during configuration, without a data event
+ * @direction: pipe direction when initialize is set; DMA_MEM_TO_DEV or
+ *             DMA_DEV_TO_MEM
+ *
+ * Early initialization requires an allocated, idle channel and sleepable
+ * context. Reconfiguring a pipe for another direction requires releasing it.
  *
  * Pass through dma_slave_config.peripheral_config with peripheral_size set
  * to sizeof(struct bam_fifo_config). The provider consumes it synchronously.
  */
 struct bam_fifo_config {
 	u32 desc_fifo_size;
+	bool initialize;
+	enum dma_transfer_direction direction;
 };
 
 /*

-- 
2.43.0

