Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261004;
	b=AFEctT4Mq9/Twv3HsYtsznW/mBYf4G4K+AZyNsx8A6yB7bmD1ns0rVQ71y7jLeNB6XVy
	 s3L2VhO8H0TIS9tVuZHuBAPFtNA8SjfjZnVp4o5KgacyuoNcW5HkJoZj+ZaIRc2jhSQ58
	 OvOYvR2jo/82atEnI61GrRp5BVL91PR/g+NId0gdVH0NJnnv6bv/2kjUpuYTKzMDCay6I
	 MaMu8DGsgoiMb8wlmer8ZT98zPx0oh8sHgS2klBf56CaoGM/B6p2NjpuQNswowKOC245+
	 siNEBRM04K3eNPaehlT5hJneCswH6tQlg2FucP+m0rPuLhTuNgOtybKeWFygktnZZcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
	b=wMDdeS/XGU4knrGJLOZyWUupqWr4iy7FNbOGWvNbvuOkEN35e239orO3YR54iO2oX1+Y
	 RkJzNLS3J3QE32tpRkZ2fR9wX+QSMzgvMnP7/YTLYoBLL74A9oZXRrMfy6Su2HPjjqDMd
	 54KOrTRfTCZaevPWKk/dLf+p4jsF9veBazWdsZAymnN+5SzJkIywprmSwpsDENaDhvibm
	 QMytD05zdhgrJ9O/XY3xMJWfztOlSNCkYlrv6aOBnpexYm2IxF6zCAjAdBYCjqaWdIYrK
	 oLHTJSxWP/+XVRoEOzMzrTkJUFLibCblXhlbpTVBilNU55n4j0422FVKhDzvK0sKQ9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EGALJn/R";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvffTsEN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FF4606A331
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 15:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8FF4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGALJn/R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvffTsEN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkBeB3114190
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 15:10:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=; b=EGALJn/RxC2cT+hA
	K3Twd22NYdYGvI5nBexkC+k9ZHQJpVXybscm2h8kE+TlqytD34jD2jh+p5nw5+sz
	rGSmaYvdxFaadd1/YXGxDSBY3HcpCExGCaXFCYb0PEW4dTOCOlXwAcutx5Z5Vl1+
	OJNv2mdCCVbv4IWRxwpKmfgP9DfYsBNNACnaaV2V330uEbU4XGjTkNnqs2FPJvT0
	xoYkk3x7AhXZt8lsEmzeD8gXq2YS9xJl2tH+iJjLf0+eYm/ngbLxC56V3/NL6NED
	SjoBl8+HAt3C9CPrjRQcyq+tOBLQtiT5S9L95Ymyk8MZN4VNl+yGvSMuoDLuc1ma
	SvEwrw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgh3s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 15:10:02 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e052d513b9so2352886b3a.2
        for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 07:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797261000; cv=none;
        d=google.com; s=arc-20260327;
        b=nzEx1BH0rhMSKJCFwt54piM3LivxrWAdfGlqCyyIPEoH32EHlj/9nCzXiNMZZul32R
         u3ND0Bx+4DXN5iPM99bFAy7pILEZjqq27F/NnD+HqmOGNLYxpfrOfPQTp3Pr12O8VcBE
         5Xq/iNSvYV7aSC7/8xFZnvkt84EMPOP1vJYD7Fv2gsmr/QeOlu4YBXUmDmbWwjMShwJS
         c37qedqM8VxJ43iyL7+H/+qSWQx0n8bcQMSk0hHK+LDZ6fCoCyCNmcRf82Ijs5luM1WJ
         vDvH5fSmfATeflKbuPm48c/f1VUg/4B4W0r39em2zANuE/tAy/sturEvRo16z7TmumAD
         rLfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        fh=fhbiNYiBivPUDyhFjIhzmaMLHtX+8ejw4CPA3H164cQ=;
        b=Li4XqjG/I5IwRVUQV/PI0LvxLGnwXglKM7cw1oL21BF9NQZrfzDr4FVJicahKwtZI0
         laX3Ri3vEdfJu0JjVEbyfvXz44BhK27etTM/UvYsqueOQJpfYac0OX9lKqyMF+AUpbVC
         3NQE6SHrOZhP3W3VwtTb9L6Rgcq3nExj0mPzqT6DtcZyWrDEIMYe8ZEPFhnZ8BqgHfem
         NavkEtRjx1VVKAf0pl6NRDqa1GKppLI2YJtTxKwI+2C3YTc9/FFZnZK24zJ5RmhKWUC8
         wax2aXQmPp3tyjwyzv8XmP5dczuUkih88ohDoIw4+aC0vcH8WjCDyw8U/tRM5r8NUdVg
         KCIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261000; x=1797865800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        b=dvffTsENvWbvu2/ii/G+CXnZdsTqUXoWZvFnF09bAJyUny/AHYQe2OfR3K3BWHtCij
         oUXfIZXXOWIgo1Bya4BRMhwEe0nv6okrJbmEruzZUe+piKxQgDZrP7szZpI+O1d6AU8f
         Ovpw4gUqu67Gmk7PzCos+J3fqtJU1TVbBZrjmrLZ77DhAuFtgv9Rh+7vjB/Ntlp96HL4
         syJZB5VpGNENpEc/ht1ptLDsRmmfWj4wDPRv1mSk0sy0LeVSYQfZVd5Nb7tnT6rTSOjM
         nr6QuJBB/qUEdIeGKwEXDoNfKdy8buV967QKK8SSQt7zvNP6/4lt17q4/FQI8gff6vSG
         kE8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261000; x=1797865800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L9XZp6giUkgdiYOf8W1Wu3rIQl6BBTeZR3FxV0ujw0Y=;
        b=rBrMT+UkZ/5SilaUAJSycXtI+ft+FwckPt1RNHny7HQFaDmS6PryPK4MIZGNmYi24E
         YKS5Hb2PMlLSA4qsyxZ2yKVP0oAoHBVa+AOrmktk1X6Z2mbaDrYBRPjLwoFhyejwebxZ
         d3bLHoDRHGV5nhRQjP4UNibbxp6SssGdAEUjIXk+9Zav65+jsu+PVDJdA8KmPX9cU0bH
         9hkkRB2+NbpXIwhdHvocQgmWDFHcUhd8xTlpf1omWPV/UU+317z/9PoPjqFKH13KuIL6
         aQ7YfCY74RfchbMnB03EuLuMnb19AdqJsJxcHVF64eW9anLCwwEUdRyu9qPyVPWAfShi
         Q7UQ==
X-Forwarded-Encrypted: i=1; AL+hErFX9cK3edN2vWHiiCWQvMk1EH49I3TcV6QT7yREMAuG92KMtP38UB+MAJKmW1kRcgE4WUQgWxAQKfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxm2n2q9oLL5Wzor60XogXvguJDMDMksSSA3eak1tqTTAQs/Hz
	JW4fKf/2dk+mz5O6D6xKK3jVm5mv5g6mgXl81a3pSbCqBeawlxHQ8jIjClIrviotGOuNalIlet9
	yoPK5p+DmFOPq+Y7rB1iYIey469V6nwZoflx39qrjo2HnJ3l6VwYyVC96i+ccA3RSN6ZLbui/Lm
	0a4EgqmazPLBRH6UHUL1DkAj/ZQF9aaLhX5PhOqA==
X-Gm-Gg: AZFdTZfy7ST6DAxk9hDVXF6YY0CCs7gpOalplLaAwJQLLNCY5UPjBgmZSHe9vME7+Nx
	ZR//0gysKrbJK+Oqe0A8FxnAjfNr4QIkbw1cOhopl3TjIIiBec9yNKihOMte6QyRsXTYf6W26TQ
	8LDR+pUU30WfCVSSr7hs6F8+RcPSLZzA72GrK0fbt6iP1ZHBDz4mDhupQrwCCxPehfVGfp
X-Received: by 2002:a05:6a00:909e:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8e9ea8c54a8mr4548023b3a.38.1797261000198;
        Mon, 14 Dec 2026 07:10:00 -0800 (PST)
X-Received: by 2002:a05:6a00:909e:b0:8e4:bdfa:20ef with SMTP id
 d2e1a72fcca58-8e9ea8c54a8mr4547976b3a.38.1797260999688; Mon, 14 Dec 2026
 07:09:59 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127122236.4976-1-andrea.porta@suse.com> <20261127122236.4976-17-andrea.porta@suse.com>
In-Reply-To: <20261127122236.4976-17-andrea.porta@suse.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:09:48 +0100
X-Gm-Features: Aa3M54ppNqfii3BqY7tflIh9YkUkYPtV62Ys2TpTSQ9zJ8EOFb95XSqhn2FK1hY
Message-ID: <CAPx+jO-DTB3bjdwOHx2VcmhcS_2TP_EDhqsm9ojAiYoH-zgnDA@mail.gmail.com>
Subject: Re: [PATCH v4 16/28] mmc: bcm2835: Pass the CPU physical address of
 SDDATA to the DMA engine
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Saenz Julienne <nsaenz@kernel.org>, Stefan Wahren <wahrenst@gmx.net>,
        Dave Stevenson <dave.stevenson@raspberrypi.com>,
        Phil Elwell <phil@raspberrypi.com>, Dom Cobley <popcornmix@gmail.com>,
        Maxime Ripard <mripard@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: QZ2Odndv_0bRwu-kgZnPaAZzrQYuhjzM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX2HMCEMxGzA5F
 eQkMmVxGrXG+w7OFZyBKjPsNabQW6PMnk2PZgGEaJW6aycQySR9gATI4aFwWCCBlvo/3+YL+/wV
 PjOb7ER6y+oPMrRWGmx/e/8MUIcp840e+ll358PmXsAgq6dx1tf2JnC4hPwjO3IW+71mOwLswlW
 VEpYmVC62UURNzMCspXtXQd6FVG2QBv5LgdjrvgNQFyAvy7fCR19IACD4KZ3lfr5NtdZZCRi/xL
 m8NTet44Zl0s67ygNXrTmiLoFyql9SXgZUSAIABDlDZBFbhog4c7C9rhmJUkEoryWJS+/USQ4Ez
 L26c58W4xqmJlOMUI6VF5CJgrUGUOjOI6JmK9xApR8SNsAP4iknuWYpWRb2mwh+sOXW5hBePOXP
 8M6CGDrUyAy0kU/zVwuYVBqWLT9GqOg2cRv6AlTEcNn6UxZnPlsweySY0WTCG+FcOfIImwNeYEs
 s7nA1qsyBb40x5Sv7Qg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX0e7gL1c9AATd
 2fCbQBVZIkhAJKKh/yYnYiCM+pe/tL5fyxYJAHxAN6Nv4E/6H8otil5bqUXtN0w9I0TUpv8u6CS
 JaEICmsiGg5jCLVIjj/tAgn+OPAX3N8=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b2006ca cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=iox4zFpeAAAA:8 a=VwQbUJbxAAAA:8
 a=ZXzQLZOou8d7StLpO7QA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: QZ2Odndv_0bRwu-kgZnPaAZzrQYuhjzM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060

On Fri, Nov 27, 2026 at 1:20=E2=80=AFPM Andrea della Porta
<andrea.porta@suse.com> wrote:
>
> The addresses in struct dma_slave_config are CPU physical addresses, and
> the DMA controller driver is responsible for translating them into its
> own view of the bus. The driver instead reads the untranslated address
> out of its reg property, which only happens to be what the BCM2835 DMA
> controller expects because the DMA engine driver used the address
> verbatim.
>
> Now that the DMA engine driver translates slave addresses itself, use the
> CPU physical address of the register resource, which also gets rid of
> the open coded parsing of the DT node.
>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>

Assuming this needs to go along with the other patches in the series,
then please add:

Acked-by: Ulf Hansson <ulfh@kernel.org>

> ---
>  drivers/mmc/host/bcm2835.c | 20 +++++---------------
>  1 file changed, 5 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/mmc/host/bcm2835.c b/drivers/mmc/host/bcm2835.c
> index efd1903c3ccd..cea7b2b6d2f0 100644
> --- a/drivers/mmc/host/bcm2835.c
> +++ b/drivers/mmc/host/bcm2835.c
> @@ -38,7 +38,6 @@
>  #include <linux/io.h>
>  #include <linux/iopoll.h>
>  #include <linux/module.h>
> -#include <linux/of_address.h>
>  #include <linux/of_irq.h>
>  #include <linux/platform_device.h>
>  #include <linux/scatterlist.h>
> @@ -147,7 +146,7 @@ struct bcm2835_host {
>         struct mutex            mutex;
>
>         void __iomem            *ioaddr;
> -       u32                     phys_addr;
> +       phys_addr_t             phys_addr;
>
>         struct clk              *clk;
>         struct platform_device  *pdev;
> @@ -1369,7 +1368,7 @@ static int bcm2835_probe(struct platform_device *pd=
ev)
>         struct device *dev =3D &pdev->dev;
>         struct bcm2835_host *host;
>         struct mmc_host *mmc;
> -       const __be32 *regaddr_p;
> +       struct resource *res;
>         int ret;
>
>         dev_dbg(dev, "%s\n", __func__);
> @@ -1382,23 +1381,14 @@ static int bcm2835_probe(struct platform_device *=
pdev)
>         host->pdev =3D pdev;
>         spin_lock_init(&host->lock);
>
> -       host->ioaddr =3D devm_platform_ioremap_resource(pdev, 0);
> +       host->ioaddr =3D devm_platform_get_and_ioremap_resource(pdev, 0, =
&res);
>         if (IS_ERR(host->ioaddr)) {
>                 ret =3D PTR_ERR(host->ioaddr);
>                 goto err;
>         }
>
> -       /* Parse OF address directly to get the physical address for
> -        * DMA to our registers.
> -        */
> -       regaddr_p =3D of_get_address(pdev->dev.of_node, 0, NULL, NULL);
> -       if (!regaddr_p) {
> -               dev_err(dev, "Can't get phys address\n");
> -               ret =3D -EINVAL;
> -               goto err;
> -       }
> -
> -       host->phys_addr =3D be32_to_cpup(regaddr_p);
> +       /* the DMA engine translates the address into its own view of the=
 bus */
> +       host->phys_addr =3D res->start;
>
>         host->dma_chan =3D NULL;
>         host->dma_desc =3D NULL;
> --
> 2.51.0
>
