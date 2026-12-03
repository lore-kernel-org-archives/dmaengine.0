Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314285;
	b=K8CQXSZNV86kZG9AYtnPBtettD/YRDhOndENshDJfF85ow57heufbcjKFHwVU6zISH3u
	 9zLXlZa81jiA0oWCIeLRYOZWoW6vqadpyX2dNynoBLkduS+D1eqUNCXjV95veLtgXxbJp
	 /aDrHdgnp8/Apu+Grce71uAM1omK5w/0aMVJ81NaWWjwawMAeXTx9R+E7jjvZpbyqYLLM
	 RMwbqiPUM2m28fkBjUkbHEvcIt8FgLqm6wvbkEUEWnKzb4Y4AJ640Fh5bqvDbgF81PCsm
	 KOhufWroLSRLhAfqIMgoX6O6pZAOZ0oy+2xNBe5t/K+Z709xQyKMxjlOkms6u9eJE0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f5sSJ64g1aFBbC/HxAqj6zWh9WXV3mlfAwD1GfMWG9s=;
	b=VoOe8Cll8TvuJTY5Cj2Go52AIupvypJJr1TEGaCcKuZ4qTkCHxHsqw/T1G34eq4Drtzw
	 V74abA0Qh+gMmB108Kw6PiHiZbK/zmwZOn1Wx1YVKHmmHFfD0qgzo0H2P4BqtmL3hm81i
	 i+Qw1SNBxoI5hygEbdl4bissUeF3y5cVQC7Mt7hbRHeoDHoTlHZ/lta4ltd9BsQUg0qTY
	 t0FVraItntkiMTAcEqHjfdTy/X1A+ugdT6J+Uv6Qj0bAACFabduyDletdZMgsGVDi7kwY
	 qtXYRE/QP1cl43pphkg3Rg0ewl9e3iDqsMT/MmoXghyZ9jmu/mX/gbwFGGUILwQKXqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jr8NJcNr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8JLJ2d2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3AB606A68F
	for <dmaengine@vger.kernel.org>; Thu,  3 Dec 2026 16:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F3AB606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jr8NJcNr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8JLJ2d2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmdIo2625370
	for <dmaengine@vger.kernel.org>; Thu, 3 Dec 2026 16:11:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f5sSJ64g1aFBbC/HxAqj6zWh9WXV3mlfAwD1GfMWG9s=; b=Jr8NJcNr2RCM4/Sz
	z9VD4aR/0Vh74NP6wQajnhZjTWbegNiFNQjXWVDHK9cGEfhgpK++Ikvx5W9wuZrh
	LEBAO/ij2yrqyq7cltW7C9LmOG9TLFAPfzBAxoEssfKG56mcXEvh8v6swLjCkv95
	ROL9Jv2yMIL79sFZCbhHrj0udKA6JwGWtsa8eF4WYpaRv0BKBJZwcTN07klCStI5
	LbtAQdoCDUn5spf6qSvO+i37yoSGVA62VQ8gk6xq3gw2yP2CQGS7UVllY0YyNiih
	KnwChur5bZoN8m0w80g0lS4XePaqt5gnSs6K0EuC5L+9q4Y5gPrqScRuTq+bCPap
	e9Mgow==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2acwu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 16:11:24 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8dc6a7e891aso1763b3a.0
        for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 08:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314284; x=1796919084; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f5sSJ64g1aFBbC/HxAqj6zWh9WXV3mlfAwD1GfMWG9s=;
        b=X8JLJ2d2zihvxRhA1uEcLePT0k77OXZWdyPNq9BsYGbzFxl7H14/PDQF5W/wBz0fLW
         MMsRLy6MXQrlkGLWZvALkI6gClTvfmuCMraK2En09o80qFZyykgxQaRk5HRTbaTeqG5U
         R4i8E6tz7zWrAOkUFcv//ndbe5Bo4OOCX84y+/OfSITUFu/2SKAVOqspQb1bM5qqUW+1
         fq5QpkmZmnpDSkMY83GH6euXeLE3tjAAnmS3W8ag2Tdx+FWPr9G/GwhHnrj82u7CJ9i8
         8vanAGhC70dt3Szoj23J6qh6Lcvr2A6eCfx1u6lhn3TiiDZ9D0si+gOqkdh94Fqe6Zcm
         mNrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314284; x=1796919084;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f5sSJ64g1aFBbC/HxAqj6zWh9WXV3mlfAwD1GfMWG9s=;
        b=FvOwPj8a0sBhCEwBNNtTnu90l0aZO1NkeebB9x0+g6ceSsSy+nydIEXfUZ5U6y9cOh
         /AjF2pzPnCA2OdEBLPogPjlMKdZp6/lVlm3XAvTxiyLrMjg50CU65p3zFyLCOSI4dGKl
         7Q/k7FkDfuax7wrQOs96wim1Dg3wjkuPiIz3Pv19YlNb33wvwWs+YuuexXaxraJ8O0P2
         aaX0G9RL2faj6TNlwJp/2dFG8M6x1hW+J0GXmJD+mVA8bI0mUyOKD/JaDM5ZsZu+yOFS
         /CnXGdFgP9vzMI+Su2ye+UxUm6X9TvIuZPcugD/E9ai0kf14GSg3mQyl3KF67sSNvDRq
         bNjg==
X-Forwarded-Encrypted: i=1; AL+hErHQo1nrwCeAa5tEBgpeB3/61Pkgt9dHgWIC1s0h4HE6muFmD+Grpipx9D6nE20mHCQHpwDvmWBU1Gk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6vmPHDDwCQlXNH0c8m5Cc4bgpeUVo0Xnfzb1nvkKW3Z9gD/zJ
	0fIQyszeti+zuTcTIWn25A1ar7x8Q8VjfyI0ayKtIxGnyf0vMXknGjv7mBEkpMAEOldr+JTH+zB
	K3HKyVnJkBUYxANfDe0XToaWnpdUfh87JFHgPXKJRylddfE7HfSzPfLavoRsVAotY1HgIE/c=
X-Gm-Gg: AZFdTZdGSmRPQJj4/40+JKF/bQ/n44CVckQIutjiJpW2zk/4QRGYd55KxUBqW3p3m3y
	O29XSf7YaVJ1iolnmjT2V8GXPxAxLgPK+odgpkz1JiyrO17UkrGoiWbDPqF1pte7Hg06tI6Clk2
	v3oO0AAI2Rmc2PfVZ8TPtDVL6TaiSoOy0peBvA5tzRt2whZw/boupLZlYztXjF+9JcVL4XTSDq2
	ZpM9f1ODhn373Wt1bShxWptKSwdW4ntDo1pQxQ9bV0tIuHhkSueHSKPJV6bZIhvh3OvCOI+p3DK
	LhIrv8oJ8mqxHZjvKmzA2fKNKpf4AjbwcV/IgxXcsDSl9fCE/Dptvmef4K6jt5JuE6s6Xy1HwKW
	SsD2ewUfW7J8hyYm3Q5cSYZK/q5wLqIEkO3stKFq7wOtNRB13bgIkwDlDIy/Vu9rIv4Ob9xOVtg
	9chArojkQ9/A==
X-Received: by 2002:a05:6a00:1911:b0:89f:2b65:2a1 with SMTP id d2e1a72fcca58-8dcca636a02mr1620889b3a.8.1796314283782;
        Thu, 03 Dec 2026 08:11:23 -0800 (PST)
X-Received: by 2002:a05:6a00:1911:b0:89f:2b65:2a1 with SMTP id d2e1a72fcca58-8dcca636a02mr1620866b3a.8.1796314283272;
        Thu, 03 Dec 2026 08:11:23 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm25011676b3a.36.2026.12.03.08.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:11:22 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 21:40:54 +0530
Subject: [PATCH net-next 3/3] net: wwan: qcom_bam_dmux: enable QMAP if
 supported by the modem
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
Message-Id: <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314262; l=2855;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=LeZxAuAXlvbglAvO4nDz2/99cmcEnvriD3B3dW8Pi+w=;
 b=9oFhESqhNBzsP3AcaZQACJ1/JkpIOLRcUxDoS+5KqwVn4DhCsa//XzQwiHQvwYq5DB+0tdSgy
 VbvT9jyKypMBqudAnUHjhhHaRWr5hLrSDTPVufoNY9aUNQnH9LD50Io
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX1OXe+aoZYXrv
 n0hJ/a8lbfgRcF/82Hw0B78nHLiG3GMgLLFf9hwgbxEF82gPUNzpLCLxBPEwcDZ/m7Np6muIMYx
 BvjlCNRvSIV8AFMxmSUHX9vk7/mQMD1KJfkii+KtUgIWMXsYqzbbD5g5R8EG8qC8muTkJp5Fpjc
 y6hzwxH2rtU6Canwo/SGM16djfWHdy69XbrgebF2/cPtPiyRFjSS5NhkOFCx05tG3tLYALVe1O+
 d1Jvq3mAtaI2epu2icL6a+d8vFrp9BPgOylcJ3WxtgZORE3A+cVZdWGdMMu2sOEg0q4s9ifAguQ
 /dv1OkdMbodCpsO7RnThqdW5BFYsOqpz6Ivxotrq9kPQGtORux6UUAKvwnXwt5M9wVrENR7wAmq
 HszbamdcrIj5BRPdzIpg7stQ8nfJO8wfy01kVs4ej1rmV86uhkodi9sO4WKHab+/9Cxda1rzqeo
 42Mfn1c9UlqTWQLBnBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX0k/8W9Ofbx++
 sxQgoT0NiVmUJHhNR0YAUZrl5VDA2IhT0rNewodmjtG7CLIOWoZUX+WuxpfT7vDjCZ6q2Ehs2N4
 z5sutLPbhpbncY73SlJLQ6b67xLB6co=
X-Proofpoint-ORIG-GUID: cBax_yINTzyTIIM7V8VKHAKAYhhPxrqd
X-Proofpoint-GUID: cBax_yINTzyTIIM7V8VKHAKAYhhPxrqd
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b1194ac cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Mw0BT7xyJJOBBMxq2-oA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1011
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030064

Newer modem firmware can use QMAP to carry several data connections over
one BAM-DMUX channel, with the rmnet driver handling QMAP on top of the
BAM-DMUX network interfaces. The modem only enables QMAP on a channel if
bit 1 is set in the signal byte of the OPEN command it receives. The
driver always sends 0, so QMAP stays disabled.

The modem sets the same bit in its own OPEN command if it supports QMAP.
Remember the bit for each channel and set it in the OPEN command sent to
the modem. The modem always opens a channel before its network interface
is created, so the bit is known by the time ndo_open() sends the OPEN
command. Firmware that does not set the bit is not affected.

Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
 drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd7523a8d6a8bb52dd9fe89 100644
--- a/drivers/net/wwan/qcom_bam_dmux.c
+++ b/drivers/net/wwan/qcom_bam_dmux.c
@@ -32,6 +32,9 @@
 #define BAM_DMUX_HDR_MAGIC		0x33fc
 #define BAM_DMUX_LEN_FROM_DMA		0xffff
 
+/* Signal bits in OPEN commands */
+#define BAM_DMUX_OPEN_QMAP		BIT(1)
+
 #define BAM_DMUX_AUTOSUSPEND_DELAY	1000
 #define BAM_DMUX_REMOTE_TIMEOUT		msecs_to_jiffies(2000)
 
@@ -90,6 +93,7 @@ struct bam_dmux {
 	struct work_struct tx_wakeup_work;
 
 	DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
+	DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
 	struct work_struct register_netdev_work;
 	struct net_device *netdevs[BAM_DMUX_NUM_CH];
 };
@@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *bndev, u8 cmd)
 	hdr->magic = BAM_DMUX_HDR_MAGIC;
 	hdr->cmd = cmd;
 	hdr->ch = bndev->ch;
+	if (cmd == BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->remote_qmap))
+		hdr->signal = BAM_DMUX_OPEN_QMAP;
 
 	skb_dma = bam_dmux_tx_queue(dmux, skb);
 	if (!skb_dma) {
@@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux, struct bam_dmux_hdr *hdr)
 {
 	struct net_device *netdev = dmux->netdevs[hdr->ch];
 
-	dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
+	dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
+		hdr->signal);
 
 	if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
 		dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch);
 		return;
 	}
 
+	/* Use QMAP on our side of the channel only if the remote supports it */
+	assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPEN_QMAP);
+
 	if (netdev) {
 		netif_device_attach(netdev);
 	} else {

-- 
2.34.1

