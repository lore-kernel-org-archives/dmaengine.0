Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314275;
	b=yv+vWyvZoks47zqgkMGNPDk9l1TPq73rWiq/IikngjZpNVlfqBW4d50JmuIBFKCJheXv
	 aNqy+Vr4F+70bhKtMtxiK/bFvaMZ9SfhnqD2ySJ3J0bgYj6d6feHlzFRgmv3ye21OXbX/
	 XJHszMxOuOTIZgsZPcmGtRSW7kOmvSetpLiEJCaekQtAp2YTvA6P0GYwfSudaOxbgZZ0u
	 LmNc5qYBU5NJvGczXGv8BqB5uM2sWwPtF6T45VDDQHH2jdRJuxVcS5hovU8XKbK0/+z1q
	 rqKG/qUJvpHkJsYGvldjMjJ+bz5RTh7MTrMJU+Z8/oJ1tY4g/xux0Ly/NVKezlKB+Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J5/OyXwJhXU4yZP/4FKYoLeC3OCOKokXIX2VsrAEeA0=;
	b=I+S8lwP3E6RMyr6NPTluKnQtnNPUSoG1rTip1SvCA3SX77wwq0sa8jLDtxrnh+7808Ga
	 6yibOvRjJ06faejM5FVfS7wh+hBOmkOO5Lp7ETiZk52u7Zog/ZZRu1qpchDazbM3LrhSu
	 tHawHI/eIozygVxoyT0AFg3VfRF2Fpu/D0OHyBX+L+L9/gJ4yEEQ0YCqbT5JdU+tr1Bug
	 UMY/jDuERGUdxNMIKwJGfZAWW04NvW3YhTkN3HPj5IbPy0iU2xUhJZm/TGVaNEFvFlNBs
	 mz2cFfu3bxKyprpXfQ+9xYPuapZQiAhwKgQoEFaH6hoUhGpi4kJ1o0fEzGo7nFiRgmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWi+0Nzs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="P/1A7ugm";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83FA606A33D
	for <dmaengine@vger.kernel.org>; Thu,  3 Dec 2026 16:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E83FA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWi+0Nzs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P/1A7ugm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmK9h3444743
	for <dmaengine@vger.kernel.org>; Thu, 3 Dec 2026 16:11:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J5/OyXwJhXU4yZP/4FKYoLeC3OCOKokXIX2VsrAEeA0=; b=LWi+0NzsjTHXdzsp
	0crMLkjqXvdP2mJ6CdBLJo6uc/LVEBSUdbBJ7RaDHHy5akWMTMG7aF3F2eapcZb6
	sM1ABV/lepL0LrUecSeviRi8VoPVnnTgBjKUPtgoADRDDxUEQJ+3rX6dDTvjfg/l
	MXB/TVBCHdqw/fuZuuaPAa4ZCjUsZqbmyawgzlD1RQfbvtnVxS3/XPuGnPCz4/dZ
	iGU3apEJV9YHM1uviSqGPxAh+1ZQl6e0W+bM+tbjSGdsDolo+jPS1tS5KhRQWkNl
	hXpKJyiEcl5th/RY4cf5ZgCRlYU8Dg6kUua///zXCNtcrJRktQ3D249bqaPF4Nxl
	y41ZZw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gaqm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 16:11:14 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so12925a12.1
        for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 08:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314274; x=1796919074; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J5/OyXwJhXU4yZP/4FKYoLeC3OCOKokXIX2VsrAEeA0=;
        b=P/1A7ugmrC1awNgCiVG1ajUTc9ypGVeM+l7mIV56e2E2Ji0nLLBuGrEDz3HpTBSy8r
         zwxHlRZhYiWEoE5ttOVpvP1RHL9K+9oBS4Q0/6m/FMUlvS1yhP4cmnPP09SVPZZdDOpc
         nc3Bc6Mk+aiCxcJgBQyNBwo6qjtHzEPfUoq5r2QCAvjKNwNtx/ojfGj8YoDuDFrwyySc
         PAnG26KnSFMH4dgeFYbsvdEW5n/rta2WyYHJ1hIuwNoH3uedK1SFEsKb84Jiasy6GPiI
         7A9rwuUGHSB0E86w2Knko2rXb5UelRm3SqP9P+BrVSeG/k/WDvlLCGijKWLe7H9y2a6l
         P8Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314274; x=1796919074;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J5/OyXwJhXU4yZP/4FKYoLeC3OCOKokXIX2VsrAEeA0=;
        b=KY6mZ53lX7L+kik1uuWgVSi4WqnsGax6o93IztuOHDCPw9fE533S4plD3ZbqY6mFJj
         dXYi8GrkgKv2GeT6Tp1OP5y2km17rWQA3jPaHe4hL8e3E5+dWfEUr+DaCtqeUk6FaU6i
         j6R2XW++9cPTSxdxcPPBX7umYaenRr6mc1FRhgLOHabKYaFkFouwM4CF4gyYqDsYKdB+
         pScEVYgYH9VRMJ7Qoh4I2Dg7Oa9DUkaZgBQb90Gv78WmCnO9R3RPpD5jWOrZSJZxavv/
         uLmZk+Qh8l/WdIfr/vespq9Rhi89N4cQ5p3VFJQb+Q56M5x+EKe0QYrbuIH5WAseCGkm
         U+ow==
X-Forwarded-Encrypted: i=1; AL+hErFLqNEIhWjjHlpuyJ0CacMloofIap525ul/HkrBs26xAsc7RtD4GPat2jL6u2BX/5Qq5fY6Eks3RIw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CMx0iAxJ7fAkavsIXLktAF3eLARJpmmpQD9jDlOIXjRR3t3GR
	pr3qh8p5RHXqJa1AxFEW2rQL33MkNptIt+tsHt/YcBNHN8HnRbZChww9eZ+GqKh1OAdHLuTGU1e
	v3BeBke3ZSqnh4uDmbUHOZS4NPRVkAAVDc+NaAjYhozUs+XmcBN3EBoOUAhx7gS66geOxKik=
X-Gm-Gg: AZFdTZd41Utubs78K1ldHQ6xb4CmXdHvUpzTB4hUdYAqZfgPJYWfcws3uuDGhROfNhS
	ejxup8hPmqs+aS8T1VqGezUEbduTTQb0KiipOh7wJ8OrG5bOLOIHDcCwSSRQOQ9dUk49QWyf7zv
	hR0k4zUBO0aFEnm7L8MGOiIz0DJcIYxb5RYA4xz1Agy7zdzQjzkHS77aqLl1L+xeAzcxtFlnmtm
	QkuhOUt44AwxC4Ty/Q7aCF4nW+0ZDK+YBNnvqhkNH4c4ulfYR7ur2Ft/otWXYwU+NBTYiV0O4nY
	RA5/2ibNzO8u9kTLxl/NzK/qXFuOIjkdorcVCmeU1eWPKzANXZex1rMi5+O8trvKdkVVXYkO86+
	7oGbvA0JYCGL5qLDtmyBtnmI6Br0qFJ39R8W+dDmsZ8Xv+G9Jp7mjzKfRGPy33lWRspoioYpRuP
	IMa30+MJ4Rug==
X-Received: by 2002:a05:6a21:3d8a:b0:414:4676:3c1e with SMTP id adf61e73a8af0-4144676430emr1756202637.10.1796314273210;
        Thu, 03 Dec 2026 08:11:13 -0800 (PST)
X-Received: by 2002:a05:6a21:3d8a:b0:414:4676:3c1e with SMTP id adf61e73a8af0-4144676430emr1756160637.10.1796314272694;
        Thu, 03 Dec 2026 08:11:12 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm25011676b3a.36.2026.12.03.08.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:11:12 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 21:40:52 +0530
Subject: [PATCH net-next 1/3] dmaengine: qcom: bam_dma: report residue for
 completed RX transfers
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
Message-Id: <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
In-Reply-To: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314262; l=3886;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=fYAAcBi+Z6SvFY2c3nMCt8os8jqSaMG7n3OFqJumk1c=;
 b=A7NkIndquwDH8+iFLYXa1aBRhz5o6UsI1cRIIZCVubRpErXh6Rz5C0cYMMqj5LEp/tpOTNmw2
 EGZyUnEMgriCYhtHsZv2qdkAQVltrENSgWDTm6ZuA63jCiG8IEs1ZLJ
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Proofpoint-ORIG-GUID: s-2vaOn7OGtEolt0eiz5keGtb_K7mGhj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXyZA+crbARTzM
 sQNSPgfm3YQ/JBogOFwDWUALMDLDRupZOvSG9ckZyAJWXiM8HYjQt7NBKuqLOdPmXBZfTGkgDJm
 5iDEQc7LZvpfblM3pwS5YMASIUAEcr2tGUPHXnubnDo6D000i81ue2ozxaL+yFK9ZyxR9Qftln3
 AfMQGYUTDs1Y/t1OZJdR4moE4hO35VZ5ap9vEyUSd7zhedF5uirh0PvMsvn2bJoYU/ei03nUS6C
 RHKP2QARZ+J6XZY130E9OVf4AJL8bR78M/6NIV1B0NyK65bc+tYz2q6QBrifwL6tZ0aOAy9Ut9a
 k1keIn3zXUVlmnC2ARpS8/huHt9vYO0EMPBwUO++ssrNce40SoyWBv0VstVH/eGzFbTOuBGCo9k
 7iDDAg9FLGX36EZeFrqgZQQDMooben4dSfpnYrfHiauXoTDYgIl1scpEnFgX/l+mpAQzt38msbv
 ldk3EhIA+w/S8Kr8akA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX7wLGGccb1to3
 PA3H251H8sKXkDMLR94k53VV5qLkSuxpV2pDGT102thqWGUGRbjYJxhnBDmX3D7MrGRiPXje/AH
 1Z10O1hVumuKj8MvKWeHaSrLC2M4Ekw=
X-Proofpoint-GUID: s-2vaOn7OGtEolt0eiz5keGtb_K7mGhj
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b1194a2 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=BUDnAa_mTI4vAE2gg9EA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030064

For device-to-memory transfers, the BAM writes the number of bytes it
transferred back into the size field of each completed descriptor in the
FIFO. The driver ignores this and always reports a residue of zero, so
clients cannot tell how much data was received.

BAM-DMUX needs this, because the modem can send packets whose length is
only given by the size of the transfer.

Read the written-back sizes when a transfer completes, and report the
unused part of the buffers as residue through callback_result. If the
BAM reports more bytes than were queued, mark the transfer as
DMA_TRANS_WRITE_FAILED. If a descriptor other than the last one is
short, the received data is not contiguous and cannot be described by a
residue, so mark the transfer as DMA_TRANS_ABORTED.

All existing users set the plain callback, which does not receive the
result, so they are not affected.

Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 53 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8b24ecb9443b0c7eafb73ecfe8f01..b5d661b9af3df05ebd1ef909dea66a98ba938915 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -834,6 +834,57 @@ static int bam_resume(struct dma_chan *chan)
 	return 0;
 }
 
+/**
+ * bam_update_rx_result - account for bytes received by completed descriptors
+ * @bchan: bam channel
+ * @async_desc: descriptor whose hardware descriptors have completed
+ *
+ * On a producer pipe the BAM writes the number of bytes it transferred back
+ * into the size field of each completed descriptor in the FIFO. Report the
+ * unused part of the buffers as residue, so that clients using
+ * callback_result know how much data was received. Only the last descriptor
+ * of a transfer may be short, otherwise the transfer is marked as aborted.
+ * Clients that rely on the residue should therefore use a single buffer of
+ * at most BAM_FIFO_SIZE bytes per transfer. The residue is undefined if the
+ * result is not DMA_TRANS_NOERROR.
+ */
+static void bam_update_rx_result(struct bam_chan *bchan,
+				 struct bam_async_desc *async_desc)
+{
+	struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt,
+					    sizeof(struct bam_desc_hw));
+	u32 i;
+
+	if (async_desc->dir != DMA_DEV_TO_MEM)
+		return;
+
+	/* Read the written back sizes only after reading BAM_P_SW_OFSTS */
+	dma_rmb();
+
+	for (i = 0; i < async_desc->xfer_len; i++) {
+		u16 expected = le16_to_cpu(async_desc->curr_desc[i].size);
+		u16 received = le16_to_cpu(fifo[(bchan->head + i) %
+						 MAX_DESCRIPTORS].size);
+
+		if (received > expected) {
+			async_desc->vd.tx_result.result = DMA_TRANS_WRITE_FAILED;
+			async_desc->vd.tx_result.residue += expected;
+			continue;
+		}
+
+		/*
+		 * The next descriptor writes from its own address, so a short
+		 * write before the last one leaves a hole in the buffer that
+		 * cannot be described by the residue.
+		 */
+		if (received < expected && i != async_desc->num_desc - 1 &&
+		    async_desc->vd.tx_result.result == DMA_TRANS_NOERROR)
+			async_desc->vd.tx_result.result = DMA_TRANS_ABORTED;
+
+		async_desc->vd.tx_result.residue += expected - received;
+	}
+}
+
 /**
  * process_channel_irqs - processes the channel interrupts
  * @bdev: bam controller
@@ -881,6 +932,8 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 			if (avail < async_desc->xfer_len)
 				break;
 
+			bam_update_rx_result(bchan, async_desc);
+
 			/* manage FIFO */
 			bchan->head += async_desc->xfer_len;
 			bchan->head %= MAX_DESCRIPTORS;

-- 
2.34.1

