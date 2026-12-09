Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828942;
	b=UOmKaNZbDrvjt8S2LDrxNJo8RYha6ijBN/sLv+QEtcHSz3SCy0hlym8Y1WBpCo4se8o4
	 m58Z7vuY1os+ZRzZX145uDSZMthYm8VlpcWWUXM7Cmks+TZ8BhiE3l0SDIV3o50E3Mrc/
	 nB7DV/g+ATda444nqND6XxBI5bpJvMTh/3A4nrQNPnHBDw5+ndkZlDowG7xPRTMsYSP9y
	 rIa1F+vgrRlkTPItZIx4RVX/0pJw73AjPQfP+aMA7IPjnk2q6OG+wb27sQ2mdusCbz3g4
	 bCJHJUYNGhzn3H7PpeJ59WRRCKASm4NyTMR7K6vc7aTAbYNOW1JPSOKgOc+pqmmjbUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828942;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OWYabbrHT7ZfcJUwmIULFcIijO6K1ZgXedSbIs/aGD4=;
	b=sAGq8Yov7/7JvakEtSgO39EVH06tBA+58PTMiUoynZmd9OxRp2YIvgR1wniCh/XwDym6
	 k0FJlH3MvbA/E6D+r79QtFizwxvBw+mFc6+IT6voxJLYCPwZ4gmXFMr2N9Myy94B+Wo6J
	 6idvaYJz9mhaahnTIQmacWzGMMbQniXtdtE+qeJHh/YahVyKb2k9TAjG2H+xt1IBkmx8Q
	 bVhlKbtsJSzw7y1K1RAEaD3O7f3L6MWVIIAf+55JiYjM25R8rtkVFL5ojb3VurLW18INI
	 T/MAE6CZDi0a61CVqO/2GA0CySIWhV/sqdV0wG1/xQLgbnsGzngMWizMcYc+Ys6YTnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=grclIkM0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=POayzbt3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF3D606A688
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 15:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF3D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=grclIkM0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=POayzbt3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUjG3665877
	for <dmaengine@vger.kernel.org>; Wed, 9 Dec 2026 15:09:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OWYabbrHT7ZfcJUwmIULFcIijO6K1ZgXedSbIs/aGD4=; b=grclIkM0BF9JhyXB
	BUTFU41JxFoWPcEA/yjtjBphot66bR3n9YdkI5f5oSABkH52zQD7nkwJi8ZYdNkp
	qZP1vUAh2Y4mFwBW+Ix1EXDBzC367Hxxf+yyLXLnkg6sg/OmWhVIjEDLRvDu7DAa
	wbhULZ7IAEkmbi7ZRwhB15YLXgE3MOVd8pVf+ZnHrUj0skld0JChHuX3WtYRlvSk
	44ELDgF4W/HFQpXcVZWdIWj3ng/pei+cx1Xy1g5z9pjym/6Q6erckoCUr6EbU1aG
	DM5v0ICebtQELvM+La6BAuWs7J2gj3L3KpP5kcm1K4PARi9AwT8XBitZIDzUF5JJ
	E+1Xcw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab7r2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 15:09:00 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67c041acd09so1311492d50.3
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 07:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828940; x=1797433740; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OWYabbrHT7ZfcJUwmIULFcIijO6K1ZgXedSbIs/aGD4=;
        b=POayzbt34I92104WKxUfQ3plofRL8N7k7u7rYxRbIgoWz+75U8TreU1joEE3rgoJO9
         Ark/+DGMebnm6pWHLV7br0KPiJBHa5fvxazGX5aNPSNx6zS9rWBN4mkgzrdcbwlgGZfm
         FTlVtI20fTdEIykfJVzrAFDt7Ooh34UOITKwDMvUGmAm1qWK5QQ0hFlComfAJx0AQ8im
         PF/hXClIGVoyMgr9XZXdaHl2SVSlXf5JztIxtu095eILv6hhD+7S8vpNp0bXQSxqRn3l
         7CCgZo+scS0uUMOxARO09F135Piw6xoKL2iHyT5sIkAOmyjM/ebo4bD4euY/OsEJh7ci
         RXMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828940; x=1797433740;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OWYabbrHT7ZfcJUwmIULFcIijO6K1ZgXedSbIs/aGD4=;
        b=PI6/1wu0C6zzia5ud6npIMdsV/UGmV9UO/Ag+ZPfAKXzviyMouNWffNTnOl1dcrA0p
         muWCRj4EOC6MIxthv+7uSHHeff0aO8zH3fz69fS324tZzYkWCWLMJTp6Pj3gKJ16OrcJ
         Iu09gpnkDHggBjWITz2C15fzyUAO323hr7mSURvCzChllH0B5gOcul9Y2NiK3J+VpOmL
         FXhkH2d8uqdv30XaMLGmMtY+9mZeh1d0E4SuTlr1/HpUzOJQZqKeUD+I7eeh6WAlLQ36
         xyWgi03ECrlsm7QMr7AcTKx0XHdHcuYOY2x2C8yUCKD22ZscYDoHOIfVCfTdzOs8xM3O
         qHdw==
X-Gm-Message-State: APuU4Z+qxLW4Sw/0rgYJESasOV9JPiUrfE5UpGMstgQu7CWRxMKFFZDH
	eXF2jNFbMA6bU/lfXWC0kRRHlEuwrxGrfRrDmG+mXZKM88RLRW7hL6VivDEHQwY/YBe8cLKavBj
	JJw54xzYzQm6M3g1BNhAV4zzq2sRKwF9Uj5+lhmIaQWLucoh+UIGrAHuurzhvumA=
X-Gm-Gg: AZFdTZc4tzbvKFKjOvnoK8RgoFO2sRAZ6EHSc1wwjm0oKhRIJ+ncnWdiOyOnPKPMlN5
	fcihVX7l5YvKyFI+JIVsAxXDbQxMPEtPXC9FT67Vv6EnbIZESfT6Fj41E4BynSrBqmcdtBAQ32/
	3bHQWSb+ul7ZfmKri0+CZ0NOyu1oJYkKSFCOsuilDYU8IpoNrQgtSvxh0bdaSnZgD6/MoVx2prW
	eXUsn0LjhsNQrccudsWYXw1EGR68NP4leRDupU+zHexSnNNno6TiWJpqf/iXXkPBXC8uYaI6SPy
	NWDkn3w+m5pEUkAcLAvHcuSf/mNWXJewqKFg/mZqs0R5Q0E4ee6iIAeXH8DUFL+0ZNAuqjp8pke
	ig+aWyDIC+s4KkmcYxbCpAIVAMAL/aCvCgeIDnat8/dG4CXzqGecyJWTbWfJI7iasDf/sXAhuVr
	0laWoIgJoyZbU4tcsMNkY7P6TaCJgBq6Dc1YyAz3KGPYoQmMYGfeeq+Z0k/n8sVBY=
X-Received: by 2002:a05:690e:d42:b0:67d:c305:ca2e with SMTP id 956f58d0204a3-6802db101a3mr1002205d50.55.1796828939381;
        Wed, 09 Dec 2026 07:08:59 -0800 (PST)
X-Received: by 2002:a05:690e:d42:b0:67d:c305:ca2e with SMTP id 956f58d0204a3-6802db101a3mr1002186d50.55.1796828938722;
        Wed, 09 Dec 2026 07:08:58 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.08.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:08:57 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:35 +0100
Subject: [PATCH v25 03/11] dmaengine: qcom: bam_dma: add support for BAM
 locking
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-3-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=11070;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=DrFL6uQMKvNlTYn9dkn6BuBb3IvELTfXMBpJrQbPMGk=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW78wYFAXbpxa+BL4J3FPq6H7th5XMe5NM2a+
 cCVic+eyIGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 wwSjD/4p+32eyTG0kH+XcSjYkJT5IiCEvlYJBoLbBeL3ers26Rk0RWFhZsZO7DW5euRcfoBTz0K
 MaWZNyEVGwIcfXnNdXCLSQK09khejIlLeYDYuFrUeEvE1HqOnEp74gYjmN3Xhy3tkR/H+Uw1CY2
 OZcXzCtkP5dD9n1fwoDqHaSfW2xJpZsrNma3GkoLAtr1mLhTFW2JYi0O+ewbKJY5OQ/uBaig3s5
 Au91C2ZKmH8Fz5hfuZvpnimMNDxv1GuzZETCNS7iWND4UsG0CXbf0cFwifVZDVYSaQ0XnhZmaLc
 b/7k6ipcD4u+/b6lrglKUptFxsNGwal/8YLML+3FeXRrQlYnouMyGRrMKOL8q6Hhr6gkXovgJ8w
 4A+FxXOeOMyykAQnLeMz+TVTM4fP1ggBni6l0dMMFemyK20u8Tkc755Pc0/jfsuYOygDp5J0jwE
 HcFKr3XGGs4C4BjYJ5+1xDs0FozDIEggU45RJA8xwlWB0RRbfi4hYxzWF0QyTEQBAH3ZHeCIZ5z
 ASq9t+petNQ23x7jjq+UZCfG1mMjEef9EOEk1TNf1UKEnx1Fz+XUpe6cOw9rqZSKKRLk/Ce6+Jx
 uIiU9AbYPk4vzcN8S0kv7rWZ6dfii+ZYfrdSEnDRMvTQolyaNicxTFceobC1HJLARwGb5noKIzJ
 DhiVIctEPj73Gmw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196f0c cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=M22sYOIkZUwly8NDlXIA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: NVTtZ1mr40M1L3vzdutbSCKg57UtWnH5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXxWmnCh0GH3wg
 p8NQgUgcYHs3q7Pyn53qGs+eFlmlBQfXD/O4uTNDe+pI746FHrsOiUFVW7Dr730bf6Han95i2s4
 JVX3TVelXtoWvC/DWrbgt6ydaewax29Ke6uvqA6rvfnqAY5eqy6AskLlu1ygaFIKAzDihPfUA9p
 vUBR0yFWN1w538qA1CG0Ns1gb2BcDDrW4F2UJKV/7QvvQXlyFtgsY22LjSq4ENUatQy9Pw+D5np
 K+msscprwaDrW8gKmhFQcm/kPGf/F6+Lz8Fe3F49Y3LMDgpW2qT06UnzJtSwIUHcap6eapgQutG
 UmHoSIUzY5ubV9oTpRdpeF4JnULJXooXj8Wyq9icSzVnp9KCvm1/f+LhZVtlcgPEHo5e+0IRA2H
 ijOLS91mPY1UjeOtMhmHQZiMq7Fh3Th8VPu2tYFjieuZFfCo92R/svYQ29jf2TxxvLgpmQxUyZF
 jXIoupP2ldxMhdaDdSQ==
X-Proofpoint-GUID: NVTtZ1mr40M1L3vzdutbSCKg57UtWnH5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5Em/AC+vtFqZ
 uXFMoeFFqF0pEMwLlPhGZJecbimexs33mxxQRf1FL37R+eP9djBs/Wnl+NqTPkPyDmVQcGatPZ6
 v3ld758KPbtzwB3WZ2EYBqrKctTD7MQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Add support for BAM pipe locking. To that end: when starting DMA on a TX
channel (DMA_MEM_TO_DEV) - prepend the existing queue of issued
descriptors with an additional "dummy" command descriptor with the LOCK
bit set. Once the transaction is done (no more issued descriptors),
issue one more dummy descriptor with the UNLOCK bit.

We *must* wait until the transaction is signalled as done because we
must not perform any writes into config registers while the engine is
busy.

The dummy writes must be issued into a scratchpad register of the client
so provide a mechanism to communicate the right address via slave
config.

Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
[Stephan: came up with the solution to write lock/unlock descriptors
directly into the FIFO]
Co-developed-by: Stephan Gerhold <stephan.gerhold@linaro.org>
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c       | 139 +++++++++++++++++++++++++++++++++++----
 include/linux/dma/qcom_bam_dma.h |  13 ++++
 2 files changed, 138 insertions(+), 14 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index a501bc009b24bcc9e0ad8531c0dbbdc067bb5d7f..5d38f39dd0cf3e35d3ce4215a725d5b51c591d39 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -28,11 +28,13 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
+#include <linux/dma/qcom_bam_dma.h>
 #include <linux/dmaengine.h>
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/lockdep.h>
 #include <linux/module.h>
 #include <linux/of_address.h>
 #include <linux/of_dma.h>
@@ -59,6 +61,10 @@ struct bam_desc_hw {
 #define DESC_FLAG_EOB BIT(13)
 #define DESC_FLAG_NWD BIT(12)
 #define DESC_FLAG_CMD BIT(11)
+#define DESC_FLAG_LOCK BIT(10)
+#define DESC_FLAG_UNLOCK BIT(9)
+
+#define DESC_FLAG_LOCK_MASK (DESC_FLAG_LOCK | DESC_FLAG_UNLOCK)
 
 struct bam_async_desc {
 	struct virt_dma_desc vd;
@@ -424,6 +430,12 @@ struct bam_chan {
 	struct list_head desc_list;
 
 	struct list_head node;
+
+	/* BAM locking infrastructure */
+	struct bam_cmd_element *lock_ce;
+	dma_addr_t lock_ce_phys;
+	bool locking_enabled;
+	bool bam_locked;
 };
 
 static inline struct bam_chan *to_bam_chan(struct dma_chan *common)
@@ -530,6 +542,8 @@ static void bam_reset_channel(struct bam_chan *bchan)
 
 	/* make sure hw is initialized when channel is used the first time  */
 	bchan->initialized = 0;
+	/* the reset FIFO has no open LOCK bracket left to close */
+	bchan->bam_locked = false;
 }
 
 /**
@@ -644,6 +658,13 @@ static void bam_free_chan(struct dma_chan *chan)
 		    bchan->fifo_phys);
 	bchan->fifo_virt = NULL;
 
+	if (bchan->lock_ce) {
+		dma_unmap_single(bdev->dev, bchan->lock_ce_phys,
+				 sizeof(*bchan->lock_ce), DMA_TO_DEVICE);
+		kfree(bchan->lock_ce);
+		bchan->lock_ce = NULL;
+	}
+
 	/* mask irq for pipe/channel */
 	val = readl_relaxed(bam_addr(bdev, 0, BAM_IRQ_SRCS_MSK_EE));
 	val &= ~BIT(bchan->id);
@@ -675,10 +696,51 @@ static void bam_free_chan(struct dma_chan *chan)
 static int bam_slave_config(struct dma_chan *chan,
 			    struct dma_slave_config *cfg)
 {
+	struct bam_config *peripheral_cfg = cfg->peripheral_config;
 	struct bam_chan *bchan = to_bam_chan(chan);
+	const struct bam_device_data *bdata = bchan->bdev->dev_data;
+
+	if (peripheral_cfg && cfg->peripheral_size != sizeof(*peripheral_cfg))
+		return -EINVAL;
 
 	guard(spinlock_irqsave)(&bchan->vc.lock);
 
+	/*
+	 * This is required to setup the pipe locking and must be done even
+	 * before the first call to bam_start_dma().
+	 */
+	if (bdata->pipe_lock_supported && peripheral_cfg) {
+		if (cfg->direction != DMA_MEM_TO_DEV)
+			return -EINVAL;
+
+		if (bchan->bam_locked)
+			return -EBUSY;
+
+		if (!bchan->lock_ce) {
+			bchan->lock_ce = kmalloc_obj(*bchan->lock_ce, GFP_ATOMIC);
+			if (!bchan->lock_ce)
+				return -ENOMEM;
+
+			bchan->lock_ce_phys = dma_map_single(bchan->bdev->dev, bchan->lock_ce,
+							     sizeof(*bchan->lock_ce),
+							     DMA_TO_DEVICE);
+			if (dma_mapping_error(bchan->bdev->dev, bchan->lock_ce_phys)) {
+				kfree(bchan->lock_ce);
+				bchan->lock_ce = NULL;
+				return -ENOMEM;
+			}
+		}
+
+		bam_prep_ce_le32(bchan->lock_ce, peripheral_cfg->lock_scratchpad_addr,
+				 BAM_WRITE_COMMAND, 0);
+		dma_sync_single_for_device(bchan->bdev->dev, bchan->lock_ce_phys,
+					   sizeof(*bchan->lock_ce), DMA_TO_DEVICE);
+		bchan->locking_enabled = true;
+	} else {
+		/* Don't touch lock_ce here, it might still be used by issued descriptors */
+		bchan->locking_enabled = false;
+	}
+
 	memcpy(&bchan->slave, cfg, sizeof(*cfg));
 	bchan->reconfigure = 1;
 
@@ -868,7 +930,7 @@ static int bam_resume(struct dma_chan *chan)
 static u32 process_channel_irqs(struct bam_device *bdev)
 {
 	u32 i, srcs, pipe_stts, offset, avail;
-	struct bam_async_desc *async_desc, *tmp;
+	struct bam_async_desc *async_desc;
 
 	srcs = readl_relaxed(bam_addr(bdev, 0, BAM_IRQ_SRCS_EE));
 
@@ -878,6 +940,8 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 
 	for (i = 0; i < bdev->num_channels; i++) {
 		struct bam_chan *bchan = &bdev->channels[i];
+		struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt,
+						sizeof(struct bam_desc_hw));
 
 		if (!(srcs & BIT(i)))
 			continue;
@@ -899,10 +963,17 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 		if (offset < bchan->head)
 			avail--;
 
-		list_for_each_entry_safe(async_desc, tmp,
-					 &bchan->desc_list, desc_node) {
-			/* Not enough data to read */
-			if (avail < async_desc->xfer_len)
+		for (;;) {
+			/* Skip over lock descriptors in the FIFO */
+			while (avail > 0 && (le16_to_cpu(fifo[bchan->head].flags) &
+					      DESC_FLAG_LOCK_MASK)) {
+				bchan->head = (bchan->head + 1) % MAX_DESCRIPTORS;
+				avail--;
+			}
+
+			async_desc = list_first_entry_or_null(&bchan->desc_list,
+							struct bam_async_desc, desc_node);
+			if (!async_desc || avail < async_desc->xfer_len)
 				break;
 
 			/* manage FIFO */
@@ -1045,13 +1116,23 @@ static void bam_apply_new_config(struct bam_chan *bchan,
 	bchan->reconfigure = 0;
 }
 
+static void bam_fifo_write_lock(struct bam_chan *bchan, u16 flags)
+{
+	struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt, sizeof(struct bam_desc_hw));
+
+	fifo[bchan->tail].addr = cpu_to_le32(bchan->lock_ce_phys);
+	fifo[bchan->tail].size = cpu_to_le16(sizeof(struct bam_cmd_element));
+	fifo[bchan->tail].flags = cpu_to_le16(DESC_FLAG_CMD | flags);
+	bchan->tail = (bchan->tail + 1) % MAX_DESCRIPTORS;
+}
+
 /**
  * bam_start_dma - start next transaction
  * @bchan: bam dma channel
  */
 static void bam_start_dma(struct bam_chan *bchan)
 {
-	struct virt_dma_desc *vd = vchan_next_desc(&bchan->vc);
+	struct virt_dma_desc *vd;
 	struct bam_device *bdev = bchan->bdev;
 	struct bam_async_desc *async_desc = NULL;
 	struct bam_desc_hw *desc;
@@ -1063,22 +1144,36 @@ static void bam_start_dma(struct bam_chan *bchan)
 
 	lockdep_assert_held(&bchan->vc.lock);
 
-	if (!vd)
+	vd = vchan_next_desc(&bchan->vc);
+	if (IS_BUSY(bchan) || (!vd && !bchan->bam_locked))
 		return;
 
 	ret = pm_runtime_get_sync(bdev->dev);
 	if (ret < 0)
 		return;
 
+	if (!bchan->initialized)
+		bam_chan_init_hw(bchan, container_of(vd, struct bam_async_desc, vd)->dir);
+
+	if (bchan->locking_enabled && !bchan->bam_locked) {
+		/*
+		 * Defer locking until we also have space for a data descriptor.
+		 * The FIFO is not empty so the next completion interrupt will
+		 * schedule the tasklet and get us back here.
+		 */
+		avail = CIRC_SPACE(bchan->tail, bchan->head, MAX_DESCRIPTORS + 1);
+		if (avail < 2)
+			goto out;
+
+		bam_fifo_write_lock(bchan, DESC_FLAG_LOCK);
+		bchan->bam_locked = true;
+	}
+
 	while (vd && !IS_BUSY(bchan)) {
 		list_del(&vd->node);
 
 		async_desc = container_of(vd, struct bam_async_desc, vd);
 
-		/* on first use, initialize the channel hardware */
-		if (!bchan->initialized)
-			bam_chan_init_hw(bchan, async_desc->dir);
-
 		/* apply new slave config changes, if necessary */
 		if (bchan->reconfigure)
 			bam_apply_new_config(bchan, async_desc->dir);
@@ -1134,11 +1229,24 @@ static void bam_start_dma(struct bam_chan *bchan)
 		list_add_tail(&async_desc->desc_node, &bchan->desc_list);
 	}
 
+	/*
+	 * Close the bracket once there is no more client work queued. The
+	 * UNLOCK is flagged for an interrupt so process_channel_irqs() is
+	 * guaranteed to observe its completion and retire it from the FIFO
+	 * promptly, instead of leaving bchan->head to lag until a later
+	 * bracket's skip-loop catches up with it.
+	 */
+	if (bchan->bam_locked && !vd && !IS_BUSY(bchan)) {
+		bam_fifo_write_lock(bchan, DESC_FLAG_UNLOCK | DESC_FLAG_INT);
+		bchan->bam_locked = false;
+	}
+
 	/* ensure descriptor writes and dma start not reordered */
 	wmb();
 	writel_relaxed(bchan->tail * sizeof(struct bam_desc_hw),
 			bam_addr(bdev, bchan->id, BAM_P_EVNT_REG));
 
+out:
 	pm_runtime_mark_last_busy(bdev->dev);
 	pm_runtime_put_autosuspend(bdev->dev);
 }
@@ -1161,8 +1269,11 @@ static void dma_tasklet(struct tasklet_struct *t)
 
 		guard(spinlock_irqsave)(&bchan->vc.lock);
 
-		if (!list_empty(&bchan->vc.desc_issued) && !IS_BUSY(bchan))
-			bam_start_dma(bchan);
+		/*
+		 * bam_start_dma() bails out early if the channel is busy or has
+		 * neither issued descriptors nor an open LOCK bracket to close.
+		 */
+		bam_start_dma(bchan);
 	}
 
 }
@@ -1180,7 +1291,7 @@ static void bam_issue_pending(struct dma_chan *chan)
 	guard(spinlock_irqsave)(&bchan->vc.lock);
 
 	/* if work pending and idle, start a transaction */
-	if (vchan_issue_pending(&bchan->vc) && !IS_BUSY(bchan))
+	if (vchan_issue_pending(&bchan->vc))
 		bam_start_dma(bchan);
 }
 
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index d9d07a9ab313288a5a35dbdeb358e7cf7858bbd4..724e32fbadb71f32dc833cc8070d28fc6b3cf78a 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -37,6 +37,19 @@ enum bam_command_type {
 	BAM_READ_COMMAND,
 };
 
+/**
+ * struct bam_config - BAM DMA peripheral config.
+ *
+ * @lock_scratchpad_addr: Peripheral-local register address to use for dummy
+ *                        write operations when queuing command descriptors
+ *                        with LOCK/UNLOCK bits set. This is not a system
+ *                        physical address: BAM command descriptors only
+ *                        encode a 24-bit address relative to the peripheral.
+ */
+struct bam_config {
+	u32 lock_scratchpad_addr;
+};
+
 /*
  * prep_bam_ce_le32 - Wrapper function to prepare a single BAM command
  * element with the data already in le32 format.

-- 
2.47.3

