Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796325752;
	b=GfWyIy4JZ1V2k26RAyUiCS/YphUmoEGl7AQJrSsQBIx80RU1Osdr2Apf5pLXnEEu7VXs
	 BfaFnO39OlW2bupwMAmjKqoJSH5fD26mzV4wri5dx/LjXgy5CCsN8obL1Ep8xDj+xFxjz
	 vhKla4TPbMcBgX5FU6a3oQgkgV+e8OAxOYRj/VMfDnkbSH3l66bWPF5wVUbuCe4CS1b+6
	 YKR6WPyQO3Zu7/B1Tfb4tF6BIGUaLxsEzBhn2D6/NMErkp2VTIPRpfrhUjnSmAYiDzYn2
	 7Z3uxrm5R/8dACD6QguM4cbwUZDOIqQG9c0vEOP+y4EgQplk56VYzEmUiH7phxyh+ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
	b=kQgRKQcNEkOmo6OBc2n6OJwvKBwzAN2Ij/8oY1hpKKEZ/lsmwdVvUbYU6axf7nwLwAwh
	 JGdIW7ylO3qHBxYsNe/ZTL/W3QpMEfF4tDc6XUhWG5pZEX2eeEZjV+Ns5Gv0Bv9ykXpF1
	 1g4MrssOcrFO89QT3n0Qt3Nr/x6Gjbz1WPlp8UAOXHG9ZiMLYKxGFgWST6c5rj2u0XlTx
	 hVWF1Z9SGlQrWAF/XPVm8t404TKxbN1m54PaKUjzQIiGtIpvxTpbhp68l66SxFP0IMgpL
	 xnA8Wqj3OxmK3gUMMGnxM2FqEYP6EBOv4q6yPGQYU274HVqjy42Xpd4TEvCM0OrUJQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8oCEE0k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tm17GFXO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84352606A698
	for <dmaengine@vger.kernel.org>; Thu,  3 Dec 2026 19:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84352606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8oCEE0k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tm17GFXO
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3ILNxI2793510
	for <dmaengine@vger.kernel.org>; Thu, 3 Dec 2026 19:22:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=; b=i8oCEE0ktCwlmEy1
	GpOr16BDv9Z7p8czV3JNUmoP7UnA85yHmLILQOhyNhTMhFGqxzbvsXhuJsyWrJEL
	Bv7+CRN5oWKWBufUTAe6UHzw939iRSiEWzPJHRvcl0GQkvdLoO3hsI9zQbSc17EP
	g5y2bKUg2V/i2rcyHOcrcpbT3UASnojySeerUr/WpNdNeAb7AU/r2jgQ3ON8cR3c
	1t+/N00e70qmlQPZ+voU2Q/grdsVVVzSHgj69Z942awS4cOED83eHxQ3zE4Vzt9n
	qAehwLtz0Iw6FXHWse+jQcwvJhGjsF2FNNoi1td1tR3VYPH4nK9l1nA4gBwfQkfU
	DSVDgg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dute55-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 19:22:28 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921246186bfso4491166d6.0
        for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 11:22:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325748; cv=none;
        d=google.com; s=arc-20260327;
        b=JT+cL2wzl8jXdyd5BZvZ4HbcfZQaj5tSZv3hHANNkp5oRqmbGiIM6r40gZj8xv61Q/
         YOwZ57AbDViNn5+rc2Urg8lOcHipk/cImgMcZbEEXu9pgx3CXDvb89TdApZ72+/rkznV
         SdXfY/nFBr3BifB5raVqEuPl/QxNH+gTutntOuIYbtuiwXTChnvuop3PWrz+Gipa/L4I
         CZgKKu7LXLUFm0ZuP/qeYwAk4DYuP74jKYI7j1VoW2sd8+ejhYYSeGg01ajM9QRFK5PQ
         oz2UpsPTbxuSZQXuFboSFoywhFI8lU23VLeY4Zbk97o5G3+xI1Wvc4dYo7QD3nq5jTaG
         8v+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
        fh=nD290/AzAP0U8te3uUlcRx8bhd0BgPdCMIq2M4wMa5g=;
        b=l0319Iw431WjRbrniwEDydcCv5hexIN70OMBr3HrA8kINYN7GC5eJNSJfBzS4hQRt1
         MgcJlqo15TwFYbqVAF6xXOqS9NWo1CivBso05imL/nWUkYU508dMxN+0d9RcW0+9K4Gk
         fnjai263g0liXT6tm+IKvDTyJVXPoEcdSzLPpeezAq91IQXVOdwZCkvOtWYdFKEofkWY
         1kuhyxPGrUX6bevrznvlTrPxdlrVM6ouOWSjQaJevRzh+nFjVTF8Bznx1gcztpra1AsF
         YIP7EdBwP0yGkfS4p/LAOio+H5Pfuep1DRv/SFzDwK6M+7BZ2Jg1ToYOu6AsY0WTU4Dc
         fhfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796325748; x=1796930548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
        b=Tm17GFXO/o8q13LBvXIw0fd20EW8iO+CG11fSEjOJHftROHzAB2hoe6QCgis4yckN2
         5M2PgnsZnsQ0jAMWbw9vQvzULFEZV8OHh2TbytG9KPBU352Mz7bKBgttQbIuYpvdHYhm
         AogHbe7z2iFnRgXIkLuh2dz3jndbGFHRBFJiGiS2ghHVxpT9+5Cj/6LCSkDdMZzaiO9a
         keUDlPYgIHgPo+wwy9inHW9eULrgVIRl4IcQnP30KXq2qOD4xnx62gR624eY/+j04msX
         wdicBNh+CVY5+lpJvCHn+VSO7cCwOb32wQ8s+PNiM1iLPLa4OdXrH/6DaTqlJnKATRUR
         01IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325748; x=1796930548;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcPcwmSxIeybL/9Auva2ojZwNUYCtkjqB7g9QpoXT9Y=;
        b=RUyKkRYW6r0RmKkLhMpjcfsxsvfniaYgLy83MVQwJs9uVqPgMYZTEyDhd3m8BZum6u
         O6oBgDLIEdBaZ9CLApsq6EwgrbJz2K0JA3PA/tjuKCfXu0aBEx0metgOsRR6z82TITMV
         fnOETDDgfSlJUsafX6tK8fT1xrMl05sBS9GG/45D2XAoNNvrcYu8aHrNMEYBUdpVsnOU
         GSXwMAixDWK5gu6r1R1mXZQeoTA8P1LHQZ/+Njx5YE+IpcA0IgskRayTA2w82utaKsxu
         KQDUD8tXg1OBsAWO4wZUI0wlDAqP6h3uH4TjPwg3pMhmo6ouSensK1IAdPwUP/FPwLA1
         mapw==
X-Forwarded-Encrypted: i=1; AL+hErGvzDWe07qGJMnGzWb+ENs+4GUYN8pv+64YHkNzbP1AV9El3NN0BkN+I1IlMTnuxzpS/mugO4kVt7s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/G4mRArWvQX0yxQJY3ChZ+04lzsMYDZsyWxJX/rkUPbQKjJoax
	O3wYna2+Wh/lbmqvjrazMcKY9CPxhmJDS7d0FABMDyJVHcNT0UCgm/wT9+LhFudbuYViBO2m419
	ME5QfmWsvc7gZnYDn3a8ad8tSZuXzZ5nVmdCFOvZ3gVW6Q+elfvV5cvD8nK4it0IHRBiWNxQFoD
	FVYCx8m0zWVGqlofBDp7QEacLG5U+yHALhZnJVXQ==
X-Gm-Gg: AZFdTZcZkjJOAY/RGPL+WdgCMAbDHxxtpcL+819l0VlrkGMyXt7sQPfH/cYxd3b5J9p
	e1509q7U2qXf9QIMwxN06uRgUDYOsu72opQS05kZr5ti+YBpREtX5cm0ubFDYh+fI57rwF2PI26
	DLg+JN8TwXDzzDKquLox9ILGrpHdHB4t8cjztz2FI+0yItt8fj9v2nj5d+rawfYDgZ9EAOP9JpT
	ytRDn6siAlro1bRk8nHS57nOkubBF3exPtvwcyNhCtlx4PXq2xkZeXjbDpaRlN/DS81+sg90Aqw
	fPw5l7S8zs6KBIyu6//1KJfp/p0=
X-Received: by 2002:a05:620a:2681:b0:949:752d:31e2 with SMTP id af79cd13be357-949bab3e8d1mr7568965985a.82.1796325747314;
        Thu, 03 Dec 2026 11:22:27 -0800 (PST)
X-Received: by 2002:a05:620a:2681:b0:949:752d:31e2 with SMTP id
 af79cd13be357-949bab3e8d1mr7568962385a.82.1796325746876; Thu, 03 Dec 2026
 11:22:26 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com> <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
In-Reply-To: <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 20:22:16 +0100
X-Gm-Features: Aa3M54oHn4-dI0UJZQpy_4HYehtCOkregAPKbd_bg-rDZAAr6ezKN2kG1mzS30g
Message-ID: <CAFEp6-0y_p6uERq-RG0ivxijGyF3ROYs-R-PeRFh0Ry38ifLZA@mail.gmail.com>
Subject: Re: [PATCH net-next 3/3] net: wwan: qcom_bam_dmux: enable QMAP if
 supported by the modem
To: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: gQklTjUxd7RDCAnHIn8k3Mv0GHmOfXk_
X-Proofpoint-ORIG-GUID: gQklTjUxd7RDCAnHIn8k3Mv0GHmOfXk_
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b11c174 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=StVHgFPQ5YFMKzf-z-8A:9
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3NyBTYWx0ZWRfX+FEPCSbjbE1p
 ffJKMB8NCTChIxJbIQxn2+GGjbn7eP6Vghoa+D59l7tDBAA/b7FE1vKL3EtmUVxxCsL9Pa6/57T
 xPixtNfJjxGfB7QsAeRCpb5KY/oMYZM+/p471PxySIdnoqtOeBb06w87gThUKWUCOcH+Twl4N4O
 uV5VJ9FB56dYn9CrfNJCc2mg/0Q4yTqKr5Vr17mjumcsNmlE/yzY07eewPj5HBPC3cQ1177KBBB
 KV0bYq1AiQkxgSeH4VcGt5Kt4DsJAF+0F23uWCk42jNNmHUfiPEu7x8eXPZULTLWyKjOnUepmP8
 HbdBoFe5/HlaOtTQTfIPHu7D5Jce6iUY8bkmI2t9E4O39fXLKbcV2bQ4RLQDO/fwVlqa231GQ+2
 /IsCvasXSrSE0oMdZH/cSjnxqeR9O4pGf4i5MkhG+nwqtU2CPK7YNlGnANmjW/nvGlkR7NHBvlu
 U1wdpCr+1rC1mdlLzWA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3NyBTYWx0ZWRfXwh4A0UOanC5G
 6UcMBvx/xpE5RoU6wYU0tFqcV9Pzr5SuNYTcfRhve5n3mF0N/RlKM1bkzTxarMtDHppeRb1qnVC
 JtFYpkCKQlAEbWOtp1TaxYAgTjYWm8g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030077

Hi Vishnu,

On Thu, Dec 3, 2026 at 5:11=E2=80=AFPM Vishnu Santhosh
<vishnu.santhosh@oss.qualcomm.com> wrote:
>
> Newer modem firmware can use QMAP to carry several data connections over
> one BAM-DMUX channel, with the rmnet driver handling QMAP on top of the
> BAM-DMUX network interfaces. The modem only enables QMAP on a channel if
> bit 1 is set in the signal byte of the OPEN command it receives. The
> driver always sends 0, so QMAP stays disabled.
>
> The modem sets the same bit in its own OPEN command if it supports QMAP.
> Remember the bit for each channel and set it in the OPEN command sent to
> the modem. The modem always opens a channel before its network interface
> is created, so the bit is known by the time ndo_open() sends the OPEN
> command. Firmware that does not set the bit is not affected.

How the user side knows it has to use QMAP/RMNET vs using the
interface as raw IP.

>
> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
> ---
>  drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam=
_dmux.c
> index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd7523a8=
d6a8bb52dd9fe89 100644
> --- a/drivers/net/wwan/qcom_bam_dmux.c
> +++ b/drivers/net/wwan/qcom_bam_dmux.c
> @@ -32,6 +32,9 @@
>  #define BAM_DMUX_HDR_MAGIC             0x33fc
>  #define BAM_DMUX_LEN_FROM_DMA          0xffff
>
> +/* Signal bits in OPEN commands */
> +#define BAM_DMUX_OPEN_QMAP             BIT(1)

It would be good to make the name reflect the field this bit belongs to.
Perhaps BAM_DMUX_OPEN_SIG_QMAP

> +
>  #define BAM_DMUX_AUTOSUSPEND_DELAY     1000
>  #define BAM_DMUX_REMOTE_TIMEOUT                msecs_to_jiffies(2000)
>
> @@ -90,6 +93,7 @@ struct bam_dmux {
>         struct work_struct tx_wakeup_work;
>
>         DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
> +       DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
>         struct work_struct register_netdev_work;
>         struct net_device *netdevs[BAM_DMUX_NUM_CH];
>  };
> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *=
bndev, u8 cmd)
>         hdr->magic =3D BAM_DMUX_HDR_MAGIC;
>         hdr->cmd =3D cmd;
>         hdr->ch =3D bndev->ch;
> +       if (cmd =3D=3D BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->rem=
ote_qmap))
> +               hdr->signal =3D BAM_DMUX_OPEN_QMAP;
>
>         skb_dma =3D bam_dmux_tx_queue(dmux, skb);
>         if (!skb_dma) {
> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux=
, struct bam_dmux_hdr *hdr)
>  {
>         struct net_device *netdev =3D dmux->netdevs[hdr->ch];
>
> -       dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
> +       dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
> +               hdr->signal);
>
>         if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
>                 dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch=
);
>                 return;
>         }
>
> +       /* Use QMAP on our side of the channel only if the remote support=
s it */
> +       assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPE=
N_QMAP);
> +
>         if (netdev) {
>                 netif_device_attach(netdev);
>         } else {
>
> --
> 2.34.1
>
