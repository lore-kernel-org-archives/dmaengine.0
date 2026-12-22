Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932304;
	b=UHW1mutwlUwbUKLzNeHYjYu53zcf+IUPnUNM6UyaSoX4ez+dQ5NOg7sMTOLGgEjP/i4Q
	 lu32wD+aVf8YCv1TbhL/IGkQ0UtXlxcGra5Fjp0S1j/Y4yV4rP1KnaFcGUSZ7odsSEKs7
	 BH1dj2QMHQD//BjcFBtoXdBGLyZmerpUAuzorSxK2BN5k96B1EfA9kGz00k86dz3gqSV8
	 6IPcC66BvE3qKA/uX5dY7ZRCAaRWa7et9U95bSm7qdqretk8mOlHlZ4gkYgzc/4VEjDxm
	 GyTEczkSbMG51JEgiZnxqTBrmCiTsOiz1eMP+efzRhwQqXHovLc91YnsCwZffYQO0xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=;
	b=XZ5ERDc9ssrm8CrmpcaeJobh0EytqKj4y+WCvj/UkMV7jcbUcToSG44oCA/m1JobNkKY
	 7tUHfFGu0nMY50S2D2he6KLP+6XmFVMCYS7a2GJN9FQmdU+i3cnhSlZcJpW4XggS5Udw/
	 n+sBFD35cjIcoz21xc5qIVLf+mNmhpXuyNYxjLxBc1TuKn0hnEilo3e/aR4WSMg4gwhKw
	 xWXquUgCqKfr80CLpJbgBgPcihql8zVTRl28E8jK6HM0Lo8DzhiQokJjBhA8gWDdeZX9t
	 XT30MWRAudsYR0QLnqgIedK34fmi2SCJf/G6O0mNoT8yxhqkmb83K878FglEVV3+7pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="R/1Yvaxy";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWjR5elt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ABA606A681
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 09:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8ABA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R/1Yvaxy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWjR5elt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BEAa2023099
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 09:38:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=; b=R/1YvaxyJdkTOHRZ
	cHFxla6a4QocNdpF+3PZWB/v0DgdH/04f6hNaq2GT0RpHrPpqPj0eRJ3xV191+Kp
	jQr3oaUdvWtS807q7bd/J9tBElrl8V6mhBYhNStxJHkYBHjVp9jMC6/LRdKCFa7F
	7DrP5o3q4MCTIz3Yn+gTKr7GJSS8EI7RwF5i9jsgJjOIQ7zYYDvBmKFAZNQxV/HM
	awowD74M0bTxr8lTCAy5jbN03M7bFuT/7yeIl+1j11oX1QQerZBXRD/NFbSaPCDK
	EzrtJ8igtZ5l00OhWER2Jw/K66kRIwGQGFVrNw33aaMrNGhep4vwRCsWiDlIMGFi
	PRq38A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvat6c6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 09:38:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so77406185a.1
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 01:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797932302; x=1798537102; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=;
        b=gWjR5eltp6i6DawhJLnVC+muvz6C4FY4bvqW7lgl151O9oko8F6TE317ztraJQpRIN
         1jQSZ7PZGwE9neGQssH2wQu/8g43mU0JST2wzUYvTecFpdb0zl7kZcw5DuVTHX2RDT22
         nFWENNyVUbuBK99iH1S0nV5BtAcvuMOZnyEGxDxpgshE2FFlwG5+FnE+xGB+kVqcgvyR
         X1iyx1adKpPhD8Y8EGogegK3fGVYLprX1SvWks5YnQGJSkcox4Fu2bBGf3c4OVKSzOzc
         1wISNX2LgOzEMgJ3oiZfybrK0zmdXiSheS7l0aeTqeyR3+M2uAJ/bqEFvsj/7aJGg1jr
         0e5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932302; x=1798537102;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=;
        b=u1Z+kAa00U3V2mxSKmiLqqMzAjqW5AgtQgIawUdfcZReFre2xuyMXBuH17MnEN/xnV
         8Y98TBX+MwxBWjgXjRpn3hYOg7fmyUEbDh2ybgN4D8kly49UYXe0Qje5UcsB9fe4XAvr
         FojPzFrpqrPZA8g0hOo+mL/DyitJEP7YYBR3R1y5WsxZYgY2q9htPbAsbQ8T61/iC28u
         +cJMfXxvJ3e14zfuGV0k0VYXvYbzwbumihDBd3tdsT7IVD8WmDCTPru6wcYY9kDRNaxW
         BzOJzMh2J2MDtnuRgLugfw9w5GYNxc+ucVOpA+kq+mZKzOw+4TfrDsCdecR+EJjL5Pjj
         uFgA==
X-Forwarded-Encrypted: i=1; AL+hErHx5KEA1/RuKzU8XGnB7cf54voOixAfmHxIyR+AlXdpiaEMiCS1Bqzi+aY+cQW4DkXwqSkYcRIoI/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGquhIXge0hgGhIlmbOe/7vtYyU63VJRaDoHF62mxH9ZyQwT05F
	yzGFSc1TU1/6YDo3P6uDBkPWq1eG8OhpgZnXsBP/Kj7IVC5lk3WZpx0vAXvo8Vbft5ryF6MAA05
	NaTRpge/PqaiB/gn9ll24gXkbtelVloAG0j3DjY/XhGtFW100oXOE5d1xbW33DPc=
X-Gm-Gg: AZFdTZezWRqWK+9yqpjCeL76OIEKOadFZLL+fld1hb0/xLNpPcd9EuBE1zE/Z9lAbML
	aqU/ECMJZ0yM/TsNDATmg+hQ7ThNKvW7Xo4DMoXlbik0V/C6Aqr6UxWLX68BDqRDLeRhWDCS1Aq
	qUrIpAeXs1ercLwfQI03yg6gDXbN3T99AJhW0mVhvji7LUzkt9MGUMUAWBxm/FQRS4ZdMmx+kA2
	l/wUb8cRyWaubvDoeDPjiVHZV1Uhgi5CdrV4NAS2baXycjB8FrBJ3bAPWejL4A5rDYiCOgBfpMy
	nBvw4Fu1TzNNlFdlsTyLce8uc9miv/kDPNG835iIssqYA7X+hHyDziRYyrHXIsSABS86cD+QQ7G
	YQGVwdsneYoEviAGceQM2VfkOyFISp0/waizayMcuXxHPpqhiCMyPVpPGVrsx1bZH8o2mEWo74s
	tU6HH8q9tL4sJcirPFwzT145E9gNGZrrDvQ74QlHJ1IA6keioMbhhWNogzzjcrmLkC4EVB7Gl+P
	xaxQEk5DFPOUg==
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id af79cd13be357-9562b5549c2mr214867585a.15.1797932302104;
        Tue, 22 Dec 2026 01:38:22 -0800 (PST)
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id af79cd13be357-9562b5549c2mr214864885a.15.1797932301722;
        Tue, 22 Dec 2026 01:38:21 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm18183548f8f.0.2026.12.22.01.38.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:38:21 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:38:17 +0100
Subject: [PATCH 2/3] dmaengine: qcom: bam_dma: synchronize outstanding
 callbacks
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
Message-Id: <20261222-wwan-fix-remove-abba-v1-2-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Hongyan Xu <getshell@seu.edu.cn>, stable@vger.kernel.org,
        Zehao Gao <gaozehao@iie.ac.cn>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a450e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QDUUISKxfnAYl8vDM5MA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX1JUJkz49TP0O
 ni7p0nViqe3qKO1vdV8roxLh/IHzy/4fPT8L1TLkz2IHHcFTdV+jM2k1JE69khbuWazelZMlNfC
 5BbNpeCdSRxCkmeuB4OFKdS1sZzWBek+O2vNGtSWfulavXBp5dtS2VZABAErNzEhqkaOkOn6IL0
 FN+c+B9kZrpUH5to44N/i97Sn2x1wiFG24CK44cvWy+tmiXDJ/0KAj3niXTOvQUR0HS1qVL0VTw
 M52wh7wjauielhCDvprw60A2e50XFmDgjWn2pUCb4aGfzXovJUc+FhWhKILJ5QhGi/tm5UB9qkt
 D+/Wrc4aOV0t9TLjlUE6l9HHeDKf1ZT9kvhpEsp9l7Oduaf2T3uFRPUuZaFERY0GM19QN5Zmfhz
 AnY5sFAbVPIuUP6zzWDoDhWMXzcFzF6jibsjdLH69RbzrrIyJ2oLo7HQZyX7AdWK0YgkO3Ysbtp
 aGwLy/igPg7CF4WIlqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfXxutJi9fE9pUL
 ACMW/aBJ1Gzg4HnEAWN6Rf3TbpzeOXud/dhzIT2TfWSwGf8HDUbIFFRL7sbjxLhb3pt+DPu1n/C
 h49AS/O7awF/+B0sr12jvYvIrlTL7xU=
X-Proofpoint-GUID: waGnnRlUesFDFCjoacV1kBYjrcD3ln1i
X-Proofpoint-ORIG-GUID: waGnnRlUesFDFCjoacV1kBYjrcD3ln1i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220022

From: Hongyan Xu <getshell@seu.edu.cn>

BAM uses virt-dma to invoke client callbacks from a tasklet, but
provides no device_synchronize callback. Its terminate callback removes
descriptors from the channel lists; it cannot wait for a callback
already spliced into the tasklet's local list. Likewise
vchan_free_chan_resources does not wait for that tasklet. A client using
dmaengine_terminate_sync can therefore release callback-owned data
before the callback returns.

Implement device_synchronize with vchan_synchronize. Clients must stop
publishing new descriptors before calling synchronous termination, as
the DMAEngine API requires. The BAM-DMUX client-side publication
boundary is handled separately in this series.

Found by the author's in-house static analysis tool.

Fixes: e7c0fe2a5c84 ("dmaengine: add Qualcomm BAM dma driver")
Cc: stable@vger.kernel.org
Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
Signed-off-by: Zehao Gao <gaozehao@iie.ac.cn>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Link: https://patch.msgid.link/179474327837.103840.1575327107966587170@seu.edu.cn
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8..8cee883c1822 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -784,6 +784,11 @@ static int bam_dma_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
+static void bam_dma_synchronize(struct dma_chan *chan)
+{
+	vchan_synchronize(&to_bam_chan(chan)->vc);
+}
+
 /**
  * bam_pause - Pause DMA channel
  * @chan: dma channel
@@ -1359,6 +1364,7 @@ static int bam_dma_probe(struct platform_device *pdev)
 	bdev->common.device_pause = bam_pause;
 	bdev->common.device_resume = bam_resume;
 	bdev->common.device_terminate_all = bam_dma_terminate_all;
+	bdev->common.device_synchronize = bam_dma_synchronize;
 	bdev->common.device_issue_pending = bam_issue_pending;
 	bdev->common.device_tx_status = bam_tx_status;
 	bdev->common.dev = bdev->dev;

-- 
2.53.0

