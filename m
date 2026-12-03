Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314280;
	b=5qAwbPXLvcV+pLEhQ+Ii5H+LXxXWsuknpf6fNB0IPfyrBTz+hVwr4aLppHdnAILk6uCV
	 IOTm9my0qg3DgjtD0PFRdbM7sAFumbOnwIxE7+fH5unQvIKhXA4nEsCRO4yZ4Yk4tztVj
	 oxclWn4B3eJT2rKe7nIDAECDYcK+x2GzxAj/ElaamtG5gd4d+J7xz96D9pUZ82dygh2x+
	 PTHKQ8tSTrD8QnJ5CPrjumFSdRxzWn5QJZXwpv5HeAi8p+NXJfmRu1uCiD+Qc4kwN5SHA
	 wJqllwrfaZxLiJXmg4E/tbwfgmsrwgD2NBmzlRrBn1W3NoUqlipstZqRYXmMMl9MWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9C1dx5iTxPKERrE3O4bGRO87wIEt/A6nPDKhmoSzMvM=;
	b=bTlB0kaj0+zgP9JRe2Jc6bfiY11DUC03JVP7/sghvHpCS5/Aerh+nJQbnzDBi4pDfyDW
	 ww6/xr9RXO5WNchqVoO9dwT0SvBQvUj8Nylh+K8Pdd50YipZYBPr/HykutWyHaKSXUDlC
	 AIu6FThugrzAKZ6XOCrAsmo1ax/Yj2vrMo0vuezozwF5jyI1wHS07mkqCV8bHwgNaxrgS
	 4hcCvaPYSIXzsXRa23rumyju2/ZJV+l28YVVgMKA1shHlj++/8GiCxdfyA+8H/hS18WyW
	 hce1I/Og6LfR+IsEu9wLfUnOgSRn8JhdOTaYl1Z+f4WCCdv0XUHQVIF4YSMy5HpOyAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bguvrBfm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EqbeMZBR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA711606A69F
	for <dmaengine@vger.kernel.org>; Thu,  3 Dec 2026 16:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA711606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bguvrBfm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EqbeMZBR
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmR9B532284
	for <dmaengine@vger.kernel.org>; Thu, 3 Dec 2026 16:11:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9C1dx5iTxPKERrE3O4bGRO87wIEt/A6nPDKhmoSzMvM=; b=bguvrBfmUyKAnUTA
	zQ2CaVcQmRQF8apIJrkp290h35X6+tVy0W5VbX8aqOD+yirTo0LypJBOyS5yEqnH
	k0mo5nmkw1FN9IHBxGMOgHN9A6w/lKCtzMbbRm9SrjrZDGWzXkxo1L6AlyfWkf8D
	fAdbk2vyABWu1hMy5bt8dWLzJly/XljWMffUjv6np69CHSUG+W7KDK0Ui5Nm0tv8
	TBZXp0KZ15f4CboVjT9b7CsORfxoTCMJuXQevFcR2aPA2S0cZnTn2ZtG27FigO8i
	LgM+aiPvhOEp3UiVCw+40+c4j66/vuVkOIHRBnskTRfprzmBhJr6barDGCTZ8nx/
	/Hajyg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395jfnn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 16:11:19 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b6463f95a4so11665531b3a.2
        for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 08:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314278; x=1796919078; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9C1dx5iTxPKERrE3O4bGRO87wIEt/A6nPDKhmoSzMvM=;
        b=EqbeMZBRvqfPIygg/q2ZpGYESGxZyANvJhCm8utTx2v5fpSZMMYQ/Yh8KFLssNSdNh
         D3gSvPSUz1dqXOCCh2YwOM5U6WMvVoTQXGhHMoj75KVCs7UN2ZkWjVHaH4qkV9KzBSSu
         NB0BWGq0mcUPa9h1qnCnnRfbdGYAa8T0xllybXVGkNXsIhZuUowhhUure0ATi0K9heXH
         AF9C/4991UAH5wVNXcuXvKeCOMLEE/6shH0RWEa3QRD9h3xBZPDKCfRmZI8uKUTGmqJS
         SoHmbPLYlCKdAAxA7xKsYzjmEyfNhjNQvCOhBeK1CXpnyPlOJDpzFpVymkEFBYfBeJty
         7ySQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314278; x=1796919078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9C1dx5iTxPKERrE3O4bGRO87wIEt/A6nPDKhmoSzMvM=;
        b=xz2R0HOT0D1/+IUmPdum0aE50kzTFuTQLbL7zTvD+3K+HefWJVF7v8hVYtGkzFVSGR
         0TMlQIBbTVKl7RQx0JXeo64nPBa8oxKI6FVBjattjm5rKWiJQLgBcFZh3qjAGz3T7mPj
         ltOo3C6z31/FdRMQS2SJivGfHhZ58kkhG/Rl7i5j9YxwFa9HItyHLFoXVeSzEpLik5sC
         BGtetKAmI0N4n1jeIB8C2T009lodCb2mTomlsbgBZTiLkUkA+HsCiGZkkVrkRLYAssWd
         CqjSTKxtDNTikDaS8JQgzYro9Gskf5A74IkJjh/vau8HmDqBf8lzbv1S3BlVALnYiQvS
         CuPg==
X-Forwarded-Encrypted: i=1; AL+hErEgBeKassUv1P1zHZ0S4Ni9xUBvVvjasEgGE9jAJzrMtF9djOdrYIdOhxQbFsfMUoKEiO6tggksncs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3sZDMUujj7+W2fo1EiAE5KtMo/hwoHkhN8ECoJvQjRh9IjAE+
	XWBJXTt7BVRadwRZODozcMLsFshxhshsfSTRadOml+dGt1l0O1SAZzmzZMD5KWR5G1Re0htv7Lu
	cofwkQ1ujTT+E6CMl7t3d+cGXKo0exelU9m9LXoUMkNG3nSx8JV56Wpl1DyiFw8ed62PMOjo=
X-Gm-Gg: AZFdTZdrGwtxcDF8E032pEUwhhtOTU2Hh8MTMDr473oTTErhOyJAYjAJhKIwhCcZZY5
	WQARWhdddOljeYRc5QPLKSklQy9PSJu5dMBLFd2//93SQUbyX8qK4FpRwwvPX8+xBfZgvIhylL8
	LHbS+4lCiajEPI20QLb67xcJGZcS1c0SAW/g5qTlzyv6oJB47UNMgvClK/aTIfSsq5t0LO4XfFC
	Gt05edOUS7slnfJGAhTRcWZBL7QVryCpewlwHa2NDTTzM2eIKbEbyaJ2iC6b4ML6DuyVhLAqiTu
	GIHccCPaZ4j8yOQrw0mG0+eOdk4PgoLzQa/Gw8c5Y0fAOozpV7kmj9BSBRUag4cHTDc9+sGsc4x
	zagbUL0d+R0x9UfRxaG7FpIWt5fNqAZcTF9D766ZAQmlNuzU7I8nhGlMPYoPuGg0VTTUkRTTVnT
	cEVuEsrB/W7A==
X-Received: by 2002:a05:6a00:c1cc:20b0:8dc:c49f:3fc with SMTP id d2e1a72fcca58-8dcc49f1f37mr1768049b3a.16.1796314278452;
        Thu, 03 Dec 2026 08:11:18 -0800 (PST)
X-Received: by 2002:a05:6a00:c1cc:20b0:8dc:c49f:3fc with SMTP id d2e1a72fcca58-8dcc49f1f37mr1768028b3a.16.1796314277980;
        Thu, 03 Dec 2026 08:11:17 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm25011676b3a.36.2026.12.03.08.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:11:17 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 21:40:53 +0530
Subject: [PATCH net-next 2/3] net: wwan: qcom_bam_dmux: use DMA transfer
 size for RX packets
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
Message-Id: <20261203-qcom-bam-dmux-qmap-v1-2-abc2e80a03af@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314262; l=4729;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=4zJDwPiQ2Y5g0jB3p1Vur9XWQ6cI2I6g8YmKBPD78MA=;
 b=LflvObbr0Y3KzVs1zZITcnqXkz80gBhJqVaO5Q4LkQDDFZnVmhunsDwuurQAwMDMfa6Np5WET
 jva0XafiMQfBsEvOPcgCzTslpn0csYCBksY3ZUovnuUATjV1Y1+vbou
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b1194a7 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=JArnCqfNtgMhqekc5IEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX6qcdbbGlcD+I
 Y7MjoVtRWmluVSqbWUnbXTaC/RTWH4XhxbMRNSkJyr1WNDHipdsXAbrMbX7ByeDI8nRMPQuRPv0
 Hq3+iAU5XPfVttT5Gc86sHDPy/OxYZZppryQ3IQHN0XJPvHyvtuCVeBC9KaGENL7QQ8nHT81Mw7
 ftUwIeThDAnG4l5TES8HjfG6BOK5QgslnGJQXdODfhtl8s2rSMFHstX2VzrlKuh/+9ui9EBXXJc
 korx74Zr/9CCA6G2lHfk7s45pQzcGQNybcg7FNk3pjdxIVpeX8au6Xg3HEazgt1xmSRr6RRRR+j
 zmJ7mT30F6JuMMGtmzVWRz5RmP2ebJ7TaMkD5rKSLx/EcF5/IWdFepufexO2OpOpSZGhrpzssIZ
 TJPQ+8qYZj37uZMWkynSbfAQ2P8lqBF4Kz25cW3bAwO0w6nj5/Om71XQjEEc6KDGDJLVHfrxAi8
 XPMKL1kjsbT58NMi4tw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXy8cgmOa9Dspm
 lHwcXc8pDTCDxf8OdmMs07bfpvIRn2tzSpLa8VzW2FwllNat4pHlQ4mZO7D40VynuJtLZmDERHr
 qT+L8EtV542OWgxgUMM/gInvfVpm8z0=
X-Proofpoint-ORIG-GUID: oqcWd8tEfWB8lKxTeY_2ve4qghAje2jU
X-Proofpoint-GUID: oqcWd8tEfWB8lKxTeY_2ve4qghAje2jU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030064

With QMAP, the multiplexing protocol handled by the rmnet driver, the
modem sets the length in the header of DATA packets to 0xffff. This
means that the payload fills the rest of the DMA transfer, which can
hold several QMAP packets. The driver treats 0xffff as a real length
and drops every such packet:

  Data larger than buffer? (65535 > 2040)

Get the number of received bytes from the DMA result, and:

 - drop the buffer if the transfer failed or is shorter than a header
 - take the payload length from the received size if the header says
   0xffff
 - drop packets that claim more data than was received, replacing the
   check against the buffer size, since a transfer cannot be larger
   than the buffer

Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
 drivers/net/wwan/qcom_bam_dmux.c | 38 ++++++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
index e1cc3038a724ee2a3eba4a9d97715f1f5966452d..a7d05b1b8b1230d1d54e9a7abcbc16a16681797e 100644
--- a/drivers/net/wwan/qcom_bam_dmux.c
+++ b/drivers/net/wwan/qcom_bam_dmux.c
@@ -30,6 +30,7 @@
 #define BAM_DMUX_NUM_SKB		32
 
 #define BAM_DMUX_HDR_MAGIC		0x33fc
+#define BAM_DMUX_LEN_FROM_DMA		0xffff
 
 #define BAM_DMUX_AUTOSUSPEND_DELAY	1000
 #define BAM_DMUX_REMOTE_TIMEOUT		msecs_to_jiffies(2000)
@@ -467,7 +468,8 @@ static void bam_dmux_register_netdev_work(struct work_struct *work)
 	}
 }
 
-static void bam_dmux_rx_callback(void *data);
+static void bam_dmux_rx_callback(void *data,
+				 const struct dmaengine_result *result);
 
 static bool bam_dmux_skb_dma_submit_rx(struct bam_dmux_skb_dma *skb_dma)
 {
@@ -482,7 +484,7 @@ static bool bam_dmux_skb_dma_submit_rx(struct bam_dmux_skb_dma *skb_dma)
 		return false;
 	}
 
-	dmaengine_desc_set_callback(desc, bam_dmux_rx_callback, NULL, skb_dma);
+	dmaengine_desc_set_callback(desc, NULL, bam_dmux_rx_callback, skb_dma);
 	dmaengine_submit(desc);
 	return true;
 }
@@ -500,21 +502,23 @@ static bool bam_dmux_skb_dma_queue_rx(struct bam_dmux_skb_dma *skb_dma, gfp_t gf
 	       bam_dmux_skb_dma_submit_rx(skb_dma);
 }
 
-static void bam_dmux_cmd_data(struct bam_dmux_skb_dma *skb_dma)
+static void bam_dmux_cmd_data(struct bam_dmux_skb_dma *skb_dma,
+			      unsigned int rx_len)
 {
 	struct bam_dmux *dmux = skb_dma->dmux;
 	struct sk_buff *skb = skb_dma->skb;
 	struct bam_dmux_hdr *hdr = (struct bam_dmux_hdr *)skb->data;
 	struct net_device *netdev = dmux->netdevs[hdr->ch];
+	unsigned int avail = rx_len - sizeof(*hdr);
 
 	if (!netdev || !netif_running(netdev)) {
 		dev_warn(dmux->dev, "Data for inactive channel %u\n", hdr->ch);
 		return;
 	}
 
-	if (hdr->len > BAM_DMUX_MAX_DATA_SIZE) {
-		dev_err(dmux->dev, "Data larger than buffer? (%u > %u)\n",
-			hdr->len, (u16)BAM_DMUX_MAX_DATA_SIZE);
+	if (hdr->len > avail) {
+		dev_err(dmux->dev, "Data larger than received? (%u > %u)\n",
+			hdr->len, avail);
 		return;
 	}
 
@@ -574,15 +578,29 @@ static void bam_dmux_cmd_close(struct bam_dmux *dmux, struct bam_dmux_hdr *hdr)
 		netif_device_detach(netdev);
 }
 
-static void bam_dmux_rx_callback(void *data)
+static void bam_dmux_rx_callback(void *data,
+				 const struct dmaengine_result *result)
 {
 	struct bam_dmux_skb_dma *skb_dma = data;
 	struct bam_dmux *dmux = skb_dma->dmux;
 	struct sk_buff *skb = skb_dma->skb;
 	struct bam_dmux_hdr *hdr = (struct bam_dmux_hdr *)skb->data;
+	unsigned int rx_len;
 
 	bam_dmux_skb_dma_unmap(skb_dma, DMA_FROM_DEVICE);
 
+	if (result->result != DMA_TRANS_NOERROR || result->residue > skb->len) {
+		dev_err(dmux->dev, "RX DMA failed: %d (residue %u)\n",
+			result->result, result->residue);
+		goto out;
+	}
+
+	rx_len = skb->len - result->residue;
+	if (rx_len < sizeof(*hdr)) {
+		dev_err(dmux->dev, "RX shorter than header: %u\n", rx_len);
+		goto out;
+	}
+
 	if (hdr->magic != BAM_DMUX_HDR_MAGIC) {
 		dev_err(dmux->dev, "Invalid magic in header: %#x\n", hdr->magic);
 		goto out;
@@ -593,9 +611,13 @@ static void bam_dmux_rx_callback(void *data)
 		goto out;
 	}
 
+	/* The remote side may leave it to us to use the DMA transfer size */
+	if (hdr->cmd == BAM_DMUX_CMD_DATA && hdr->len == BAM_DMUX_LEN_FROM_DMA)
+		hdr->len = rx_len - sizeof(*hdr);
+
 	switch (hdr->cmd) {
 	case BAM_DMUX_CMD_DATA:
-		bam_dmux_cmd_data(skb_dma);
+		bam_dmux_cmd_data(skb_dma, rx_len);
 		break;
 	case BAM_DMUX_CMD_OPEN:
 		bam_dmux_cmd_open(dmux, hdr);

-- 
2.34.1

