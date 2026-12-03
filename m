Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314269;
	b=Uae50UnSmn0t45y/zndUblOYcxSfR/6l8c86W6MoIgcf3VeTZF8VwAl7rSStgpPJVUGf
	 1+FTdNtqtKCE/5qnHV3UhhWhTvqNPReA84uoCvrYrPkpbyYLHJZthHJCZgJhEeBbA1n6/
	 rsvY9kw5BYGQwQ0PYvFxoWA5L5MtKe2zdqm0PdcjBGJyAWxQdpmwkKAn1g/17RX2GxWVf
	 VSnO5iadOOznBJArbgVrd+aq8zmkhJu8OT1wSEstnPvZNdgnt8gkgUiJMvdS6lx2FFpGH
	 5DvVem68V245HDAbEY/5+oij4WodAKd7+NVi8t//ZbyQEuHCI3lItLzCgxMGlpf6Xvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4VBGEnrwjZU+Nq62m5JnuuutLPfK5pJRLcvsjsPqkkY=;
	b=R7MQSBSwzikXSf99Cru1PMAXTTG+nfudCP/GISg1eksUp7/f2D2gr1gWtWsIJaepRCZF
	 fBMq19Azqblej7uzuSMgY1sjspPvYEGJ+ndNeJaTIEKD0ppI9O1fGONV6AzwzpREj0rff
	 gXLd3XdZxbmMu/NM86xY+YxSJOTydgNP5ErTMGzwnY465PaLLr3r/EZe/8CvEgSlaN8eV
	 QbHOpTxRj8BmuJe+yTBPWR2NidakFcutn3xZJtFF6DdCz1oho1gtYMQTmhvXHK4Bu47Vk
	 k5ogu74NURY4I8U02gqfH5mA5lt5nMM33OA0Bnythy9N+z100u9QDVIVN/yjYTQ7vQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWC4Dygp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=II14T2GX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56ADF606A32D
	for <dmaengine@vger.kernel.org>; Thu,  3 Dec 2026 16:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56ADF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWC4Dygp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=II14T2GX
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fme2h2625387
	for <dmaengine@vger.kernel.org>; Thu, 3 Dec 2026 16:11:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4VBGEnrwjZU+Nq62m5Jnuu
	utLPfK5pJRLcvsjsPqkkY=; b=KWC4Dygp/zGXVoryeGbUbRGbmDfSyjOnh+YfPa
	KxiCWeXbsuF/f8BqO9HE0oaYpDsECkET6x3vKPzQUv7/UN2Scyybp97WXS7FHySX
	tCkrk4ShLCPM7+Ud7yEAI04G7/FtC5BxzAeCTuVdZlNmvIxnTlk9Kk2hyRumxMAE
	zsxLlEUIs3HSPUDDeSHEXr3ogN1jJ0FO/14SBV+OOL55u6ITRi+NcHu+UgX3D9xf
	/M4JJ5cYXoSp3NKpdBhpYEX2kAFBCvLHio6PSVFqqA9hHhLk/dWsmKngY0nIlyYc
	D7yowAL7b4dMPgV8CrHho0w5HeWYy8n2Cl0aiQTe4w+8iOow==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2acv5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 16:11:08 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cde02b50dd6so848160a12.1
        for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 08:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314268; x=1796919068; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4VBGEnrwjZU+Nq62m5JnuuutLPfK5pJRLcvsjsPqkkY=;
        b=II14T2GXwkYJDggz9nwDsDvdmWWqXdTDOZKpbA9pXzaq5FCQsZKuytTa2nwjbhgBmq
         YQOxD6fyVQs1Qq5dKEoF32ffPP27HaLVaGUub3oHViPOvF32BKHzZyEanv1AQdpvw4Bv
         BLHBUEcd8JpmxmsU3B1uNgR9a4a/yDnUbxDvVbR31VdTmkxxNH4Lb30GaWOxvXOROsY6
         JepXJPkSBDKb6DDVFLbDGW0LRTI9V+yzdnDQ/Fvxe/i88nI5Xr8DB6GsLx8EzBt7U/o8
         WwAF8RWg9BYOxar05NHAA/nSHOmwwec/VooFN+zQ5UpdgaXi7APkWiB2jIQFskrP7+0F
         uEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314268; x=1796919068;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4VBGEnrwjZU+Nq62m5JnuuutLPfK5pJRLcvsjsPqkkY=;
        b=uqff5yH0fpWr+2UbSM+Z1DhhRoijK6owMyxNZtyAnFYJBkvX6SnYbIdASjwLOr38YC
         XLnI+KI/XnC2S+IrdvtP5Ka1zFpDQ1MvccvUp4tfYw1/eipPaTYLunPr0ptQeuIw0X7T
         M9EexGSXTikGevUvepIb5R9cP8FkZriNSK2uoSSPNKGUsJy/2oRrQDGWZPe0VIXVXq1Q
         BwxzoFnJXSWeoHzEoEHA2rrQwO00T83Yp0+hF1I4XwAtjLkDRe7y8vLPGXHUEbjTlBnX
         B5+T1n9/RuPdrwp8XlpliJCG+m8ru0Fr0JT34l0GZKhgoiyACmqvaijjydZGhiSUzpW+
         Zt2A==
X-Forwarded-Encrypted: i=1; AL+hErGzvhcabklbX4+2YYqCb3yOD15zs1QstOraGWMK2AV9bBTrqPPDYLVDm0mp6tO/78mJBuDFbCM+g/c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OlJuGHPKEgcvSVU+Y+kxmHLVKboi0Gp83JSF/UcVixIGyz64k
	vzxiQ1bMwGb6L5tCXB1WkG69hwzTsresH2dqSGxIAo87d4VWlLwTxiamCyxOWNhsMAdQOm9f9KU
	GmN4psitwXmthp6j4iAAd3TJtPqRNoYn5ecS8mQCtwIASvaYN388LUknOk0rnkrlJ6iqrr0o=
X-Gm-Gg: AZFdTZekm92Sqo6jE6k2gqU1ZqsVgRiBb9E+fgonhDJvS+Eho9tl9TgFfDF48El3vpZ
	GChaGDuQIKApNy4ndu6AQOMlvgb0JMBdsoa80yTWArdm44Zzm+sqpIvBReX1hcxK0EwAimzvxF6
	yQjVcXgmrUjb/FJn8Gs7Z3TnkjM1bb+zEeFphcdt5+KEfuAdu1TMuyD/IHUP7uoy4252ty1gD+U
	V3mBUxliSRW13kNm/hgkfzqDfaA+o12e/TWC7bfiVZQ74ePv68fGz1f6GzVGcee2UqL6Yh5UsdV
	n4VFb0lo2mbvfKh5wmuZP6nVGugZ3Oe8oRe/Av89FenQni8/pIJDhlDC2J2m62FH7N/7KkEnn17
	xhGS+/UDhPtkbxUg4MDfDrRqH1NB4NccGIol2JYLoCav/WpaO8JY4P8tuRgnYEQQlU/RI/Ly1eT
	V96cKaBYE+qg==
X-Received: by 2002:a05:6a20:2446:b0:408:3e4b:799b with SMTP id adf61e73a8af0-413f7376e56mr2083628637.20.1796314267942;
        Thu, 03 Dec 2026 08:11:07 -0800 (PST)
X-Received: by 2002:a05:6a20:2446:b0:408:3e4b:799b with SMTP id adf61e73a8af0-413f7376e56mr2083575637.20.1796314267341;
        Thu, 03 Dec 2026 08:11:07 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm25011676b3a.36.2026.12.03.08.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:11:06 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Subject: [PATCH net-next 0/3] net: wwan: qcom_bam_dmux: Add QMAP support
Date: Thu, 03 Dec 2026 21:40:51 +0530
Message-Id: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIuUEWsC/x3MzQ5FMBBA4VeRWZtEG9ffq4hFMcMsWrRIE/Hum
 rv8Fuc8EMgLBeiyBzzdEmRzCSrPYFqNWwhlTgZd6ErpQuExbRZHY3G2V8TDmh2rpm655rL5MUM
 Kd08s8T/twdGJjuIJw/t+0o1/Pm4AAAA=
X-Change-ID: 20261201-qcom-bam-dmux-qmap-6879f7f485ff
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314262; l=1628;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=BD6aIzsmX588R5LcIT5+i7sgty9xhc7ZZ3YJfgxAFRM=;
 b=izA5LxWXTwEx8+qGQXm0sdX5QCNbCPQ/bQipF1QJkNVfQQ1fs1gRlWJTSJpvMY0M5ksHLRd56
 857Jyp5Q74MBTPQ582I0XV46HSoCG21OVkQepLoMFBAMATIGKkyoIdt
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX8P8V3QzKqsTR
 nqOu8u6++n+aKLhyQNRcgG027GZUAJUjQ98JFdUxk5wDQvlHPmTZ4/WSFFx9c5hOoe+Pxr3dYm5
 pVDPgcEul4eaFNiRpZgq05OyaXMrOiaV5z3Dz7VgjpQWCyPxgqrbQo2vDk/sKYgNOV87koxJK4l
 8IKqi1bez0B1MViYTc73hhDBiqyVK8y62RZ6YZ/pcG3/ENIAcKag+PG5faVuqBiQ1oJCnLiqRGZ
 3GAhP4vSK4+xpIV/fRhEXQGqTwqGiPJXvF5zrywe/o00EcG6hYjO3zRRRLvkNsr3jl74xt443DU
 Q64VXxceR7u0C/aGJOi9XMidNScVb6a9XlG8cVD5qmG/QT/89Ul3tfAsaYfHebQOXsOSIuTf0uo
 ieRecPNoICjDCqqqHiRiKWdZkm2FE1dmra9lgj8Rxpf0euGh8LORWbZAAxXlbo4k0dZubrvXb6E
 kU5NN0rkWm5hoEVDk8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX/U0Jh2LshdQj
 ijcT3XXpjMV007p7IiGyK/JFCS+SdCRr/Sl5+Ip6rJZC8x+YKeUCFhy6+e4cAJxyQFQVlAOmx35
 JwkFxCAxKhcsrwm92jaWYW1CGMfmMa8=
X-Proofpoint-ORIG-GUID: 8Zl-TPvXiGLAsndXPX5HU3mfQxrYF8YS
X-Proofpoint-GUID: 8Zl-TPvXiGLAsndXPX5HU3mfQxrYF8YS
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11949c cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=b1Mqds1u8HVsHpZKM9oA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030064

Newer modem firmware supports QMAP as an additional multiplexing layer
on top of BAM-DMUX. QMAP is handled by the rmnet driver on top of the
BAM-DMUX network interfaces, and allows multiple data connections over
a single BAM-DMUX channel.

Two changes are needed in BAM-DMUX for this:

- With QMAP, the modem sets the length in the header of DATA packets to
  0xffff, which means the payload covers the rest of the DMA transfer.
  The BAM DMA driver does not report the size of completed RX transfers
  today. Patch 1 reports it as residue through callback_result, and
  patch 2 uses it in BAM-DMUX.
- The modem only uses QMAP on a channel if the OPEN command it receives
  has the QMAP signal bit set. Patch 3 sets the bit if the modem set it
  in its own OPEN command.

Patch 2 depends on patch 1. Vinod, if you are fine with patch 1, could
you ack it so that the series can go through net-next?

Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
Vishnu Santhosh (3):
      dmaengine: qcom: bam_dma: report residue for completed RX transfers
      net: wwan: qcom_bam_dmux: use DMA transfer size for RX packets
      net: wwan: qcom_bam_dmux: enable QMAP if supported by the modem

 drivers/dma/qcom/bam_dma.c       | 53 ++++++++++++++++++++++++++++++++++++++++
 drivers/net/wwan/qcom_bam_dmux.c | 50 ++++++++++++++++++++++++++++++-------
 2 files changed, 94 insertions(+), 9 deletions(-)
---
base-commit: 34d30f9e1f2d8cb25c12ae48572143411a6d278b
change-id: 20261201-qcom-bam-dmux-qmap-6879f7f485ff

Best regards,
-- 
Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>

