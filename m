Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647600;
	b=tpDE7pzVSdRVInPz9SHB46/k7o8LY3AtrtjasKHauExgXURCNJ9yOuMLo+mwRdD4pi+A
	 oO94RqMvphG/5u1GkHzjhRFbxxsUAma1uF1gaaofQItb6b7M/UnCQjdZYqTIZCdmV8G7P
	 yV4bz1RDGAP70aAYysSYZ3+k2kYJVFiv0yQAofaagNspArozPHB2kzBv+Itc/FMhrWaV8
	 lNKPhgFAYbcptCbobWmdqUtWdMmuX2Hq7klPZynRCNQhfNU5cVzMu1eX4cbiaRuXFclXF
	 DSO6dh5GtBfaLSU9BeBdlibsTA5OIpdOJFNfpX3GRrs9u7+wgrytJknnmlrk/TC/wOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647600;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Uv/neWp4Eaa4wIoKFeHHlrIIM9CpYCfEbrWpMrGH4G0=;
	b=mYziz0QKN+9+L5txPrwa9gp3yZsk9sV4rx1bSN9Hnwo1z142KbmRPeiN8KD0B+g6xj95
	 rcG654vJeWgNNTdAGa9XblHCsBWixr48XAuvneVh5VOpKAKTuiU9up538Iqq68+5ZBVRE
	 /M8j68J9DzifAsyJAGFOW7KF4WvrSwXd1tFn9nIOeK8KHGO7Rze5dQqAk6Hb3Phm/T1qu
	 mfbqSDv9tIdZjggew+ZNgDRRG1qHtt05iug7XHnXYVg37fBh+QNsx9FYHdKHnfER0d7Md
	 bfb4rJjl13CA/19w0MZkZYkx+WSeAgoVGNiOwGlsK1H4hxvHN+oiXrJ8jyA+goFDAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=O9tnfRd4;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=EE0ss2Ji;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E6D606A6BF;
	Mon,  7 Dec 2026 12:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E6D606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=O9tnfRd4;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=EE0ss2Ji
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647598; bh=Uv/neWp4Eaa4wIoKFeHHlrI
	IM9CpYCfEbrWpMrGH4G0=; b=O9tnfRd4LwzPgBH8ppz/nLgHaMwUaLFe3BvEKqThXaNYSW5OlG
	qGfEPW31R9ZqQbihFObyg5u72zrZxni/ceCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647598; bh=Uv/neWp4Eaa4wIoKFeHHlrI
	IM9CpYCfEbrWpMrGH4G0=; b=EE0ss2Jii9mPGsUVQW7pCOxm8ebyFzBo2NYDoibD/+E0IuANcv
	FhNHJBiXI6SUfwwDFZIzt3gpYuvTCrgrPabNyPGbpQ6r7vBKmJ0HVrUEQPY2Qkt7t8Yp4yv3pRu
	sTOb3zTa6E7wlf/x6+57kcc9yOSunDj8y/36ppxlmqO2gENuvHMUduUuBfjxfKy6MW1pfgIfusB
	cUb+z7gy/csPatVHnzs2plB9YjOl2XspxuftCn/dnYppDkQjqGtw15dAqfCq8JJ3c4apBFhCYIu
	alufv6syOFmsLqTJC5T5l+ZcLO3ZpTqWBP3R2LB+mxIOWXo6VcVSWnAiFuxEcYEuPqQ==;
Message-Instance: m=1; h=sha256:DM8yW3how68z2v7HRfz++A5YlmYGoWhC00v14pDW
	4VQ=:NpiV4Hxl+DetLRByuod59/4U7g6E/lZCXUqHFtxrChQ=;
DKIM2-Signature: i=1; m=1; t=1796647598; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PHBhYmVuaUByZWRoYXQuY29t
	Pg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5l
	bC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2
	Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:/S7cPE4sybsrwQMO/B3WNMIzR7nbADJPKbdra4tj
	OFIxqrA7XyBuiabUv7NIv4Up66qOAeplYSX+NlGQ6XybDA==|v2-mldsa44-20261206:
	mldsa44:/tJ5Dq/rS0kZGNzXxROdMLiQ6frZnmpIeR3o0FdLE5XKR1gEmfGqA4A1nCg33bYU
	EpfXCMasxpX+Xg/djW8nZn8noSuWtbPnFIXlptw4MfNiaVV+X9mBPCJFrON4JB1WI4U4DHD1
	rHTxbcPuW1dUX0eMZZBO0ijbErF0oAfNxGjw2DMVN2Mr/tnC6Lyn7J9GIBq6Dv2mUs3uPmCY
	V6kOcsgoP9KEYAsB9L81TuPq3T93AMXnvGyRVVkaueKMPZcKZjVQOUE92iEXAsh3xNS4gtS8
	pegoe9jfYhTLs3Yd8ofPGmVLQq5pc2eb3OJQV+qFDKRFzbEQuKQY36ID6EBefngnxJijVUiB
	JEldDlsd0YG7ZhcDqZnysFYevFSS1RORoub9aHCfxnBrSp7CB/UZbKIR3YPbNK16XWYhnH2I
	NT1ifo8BMzyQKzH0jP2+P5EBoDNsbff2z6rI98AvBN3n1LbodVHJX7UD/X9PxVkjG/SG1UQi
	4L1iZwN9+Di4gYQE7MLXJn6hhlR0eDc8GDs/89fMA5ucE2UGCyRF5VEf2T2ObGsMtvFrWPkS
	bFnwT9YaYrpBdYP7QUYaDzvjzbrPp3LZ7Rek6jFW6Mpath5tgWSUUVgTUsqcrH8xerQKOdgr
	UrK4V8HzpoI7gUbINS1y1B6L7DQedLnq4Z7+ej28YqumBmwI05sTOteL+/4LqYsBCFkI7+vD
	YM/2hIA+0nbwIYCUi2W2i8WSvK/Qei8BVA+/JuBMCYwgvSCQpp4d3TwapYj149kPq4Nu5fT3
	QEVJp6hRjE4Mo1lH80Ww4zKgjlQm6UZuXp+jFRCgw329d/GEVMgIoDaSHSwyVzsxRZbmH7A5
	+H1gm6vlthhc/A9n3UEFKU2Rc9+ZTiAN9decGNkPql1RzTIX1/g7W3vbjYNWTZIFC4H79rWn
	7Ddpb70YSU1L+slWhiJtrp7sYwqgzGcWC6lOZe9w1KkQ/TA2zeK977e96GUipMF27oL2FEzM
	CP6z5VZ+5GmGu3z3mLJyrHCca1keBZLfAMfriY/YWr7rSjZ+7+rswT4CmRlIBdcfvEErM77n
	Fs8nnlWwY/439BwRBco90qi2PsBMCHVAR++tv/wv3Ub7XvsHk6FAKUEFCX5YoJRcTOBG3lQY
	B4okBEbqLMnvOQowr+kWT0FXmhN1I2/qBckJ1rEq0uNaUFlOpbYyZTTjLeRq/mWIMNcKJeQu
	xSbKt8ZsZCWi6OW/1h3NadsT4csowqrq4EymV3qfsFsi2+ipgnGu+XAI1WrsLbDiXmCjD0UJ
	lu/APfo68vwYri8dYdv3LDVLY8vZszFTdgkvHyV8qBPR73dDwdUj7FJBqwxIQtmm+Q0VgdVr
	3ALXL+kfPCCeNWTKeKkEnMLB6+tQGrPs0/xdzhkwOEddfHI3CVTYFgL0867S/dGIhbIjJBdL
	jZEC/4CYi/sNlVa5mlis4OAFVewXVIIvYHyjbcxskZKhi3c+DOtCvIwwlG9cVTksYoYstrRA
	MteFrEzTcvEo4hoPEc6hbUSIaDw8LRL7cN3+OFUnCVoz3+eKH6U5QsaRTMZzrssbp3SS1c4g
	JTb7J5ZGzkM5kLvlvV3gl/ZP9YK+DHR6JvGadulB2jcc8pix1dNzdFirMW1gCZkMB0RK8w1B
	orWtBrNiSAmaLXriYqNaEmHVUrSA5dF3g4d3jtZAd5Qbkd7620cG3Z2zWpS9beRIqZSh9kP0
	yL3NbHr4v0jqAPNV3/cxUjHbjj+8BnQuap6Cyh3TRZW48jTB2rvz65xISBMr9aBXOwcfOYmZ
	pilfyGilet09zshWFjoFWVqDtfZahWTQENCifqn8g00WNLTKGpxuBAXL8Sjeu5vpZtmVpjFy
	yrYkjN+JSfog7ZpZHdQmTCnrgkT1en5zkod4wlo3puTth+q13nDGRQc3lJU59Xp1d+aIoQ1G
	IaSuuxRcHbpqCb/B8cj1tk87E0kBxMS8qpL5NQX/uEX3IC9W6G86qmh2EZJt6arrxhINQt4M
	FBl6AwjnooHgLvntLvjt7P1+tGcufcqBmGKTpBErJsTO9tUSvClKYsGEJcGpNA/7w4+RzscO
	gUZYrUzO/00blhHFwlNB9a+jm003yKh2x1lSLXICJabcxefon4YjCSKedItzu7K1q0RfkjDS
	2XX4iEmKmuqp5/525/vboLgGzxE5Ov77B0mohKBXAIpI7m0jkY+V6/k7zmV+jNl7qFI/MiG9
	m3CpQQX9UiPGLvT4qdcjtf5M30Ol2NCbwue0r2wvQn4ssjBVqh4c7qCXE9K4s7rhM7neNw5L
	+dgLs6qV4EYcfvK7eVS5B3oBZsXjOGLtmpno0zOkXUd01NJz85nV/Bipx0lZXihDXKqyj8BY
	9hVayIdVFxLroEpInO0ycnfJ63Dx9i8L8jy+FSnPzP50ZxyH18i0y8AF3UeM9y+uzSNU7tgn
	2qvUpiPDvPM3U+eqCcLLZ4htWsrGcdbQN5iPRADQMkoGAU459nf3AmblVnZM64jdD9X9E34u
	cGMleGLjwzX6ywVonsgYQM4NtrUxoZud2QFSxnG/vAwPVJjXeROhlEMi2xCICpnf58KtYM3y
	oVWLjHanM6gRdcMbSI9WczonK6eRwO4ESakY+eoH4Zzdq3es9C9TBTqIR+i6GrLbzp04Z8zZ
	CYtBVpE2/En+gp0ufjkIa79dkY38Y2g2ebLr9tFXpSVkO92pswxv55NyS7Yx4Z11F1s4ugTS
	VYtzrCfnd52/e73NSRs9wihjKiNCZSsw1KCCyZRpO8Zb8jiZACCexpuWtaRSx7wUSlpzMPHi
	WR3wRVVHcbCiUUPLw7ufWghVTaEMYG+8HyjPVT/AoJesYZz8zk9YVPTHiStf05CGhOoJ+86t
	7pyHEWD/F+3xv8UF3gLPVUZfGjOOooQaqkUowI6kaevzNKBBbfRThmAR/EY4zr068vmEzEih
	Tbzv3PTcsydn/4QOc1nkoskuVbl8D0DRhALZ1y+BEYSqp8CUsDDCWYvw6DpmCzhi1N1DfxWn
	dusbZ8BcbMbmCBGIWqxSVwOwaYYEkEZfMrJYxmRS55WQvD0TjICF7kVQ2+QXh9upqWtEvo78
	q6dvtUvoXBxALmzEDqqU7WHiS30CFCIqSlt0eJGWl6Olrr/Awszf5QAlNT1kbYKEhpWco6+0
	19/nHi9DUm174fb5BiAzNkdjhbvH0djp7QAAAAAAAAAAAAAAAAAAAAAAAAAAABQlLjs=|
	v2-rsa-20261206:rsa-sha256:PEnVKhHwSJMZzb0Tj74cplqq6RdEvnYARL3yKwpYXpFGWOzo
	E23n2SS3pXmquQIHk3VReK7aiZxfXCDewNs4UkOzoTShpGIY8Ot/8PKrDNmHIzR2tFYxMRC+
	bb3y1WDL9K5bFz7IG8X5RpPFjODAjkwW3QG5Cnj5nEkOX2BjFotS2o3k1wqhJBiNaNs4cqVj
	pnmsjNATcD7JKXBQvET2+Z4XdCvjw+IwDwFLWRdH8AXPn+FK3nNfmgk8xCAJoj0zjODRGfnE
	Dh7y/k+VMJKJQit/RPxjBTFISSexjmW3T/Kd2xKi3TV/o2ZCJs51vdp6tQZLs84TSjEJBrNe
	4r4e7A==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:33 +0300
Subject: [PATCH 03/16] net: ipa: add IPA v2.x register definitions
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
Message-Id: <20261207-qcom-ipa2-support-v1-3-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
In-Reply-To: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>, 
 Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=21914;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=NpiV4Hxl+DetLRByuod59/4U7g6E/lZCXUqHFtxrChQ=;
 b=WeFn+6ZGML/sphmRKKniK/qUo2JZ07fRiA57XX+1MjE6+HAQHZbuccPAYRW7uoIENABgJA1lJ
 1Y5w5avLc5PBagvpwkDhdBfw4xDhJyHpNxcYuvkjWLbSvxWVqAk4X36
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/Makefile            |   6 +-
 drivers/net/ipa/ipa_data.h          |   3 +
 drivers/net/ipa/ipa_reg.c           |  33 +++--
 drivers/net/ipa/ipa_reg.h           |   4 +
 drivers/net/ipa/reg/ipa_reg-v2.5.c  | 240 ++++++++++++++++++++++++++++++++++++
 drivers/net/ipa/reg/ipa_reg-v2.6L.c | 240 ++++++++++++++++++++++++++++++++++++
 6 files changed, 513 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
index 7bfab02b27b9..4e64dd9170f9 100644
--- a/drivers/net/ipa/Makefile
+++ b/drivers/net/ipa/Makefile
@@ -2,19 +2,19 @@
 #
 # Makefile for the Qualcomm IPA driver.
 
-IPA_REG_VERSIONS	:=	3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
+IPA_REG_VERSIONS	:=	2.5 2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
 
 # Some IPA versions can reuse another set of GSI register definitions.
 GSI_REG_VERSIONS	:=	3.1 3.5.1 4.0 4.5 4.9 4.11 5.0
 
-IPA_DATA_VERSIONS	:=	3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
+IPA_DATA_VERSIONS	:=	2.5 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
 
 obj-$(CONFIG_QCOM_IPA)	+=	ipa.o
 
 ipa-y			:=	ipa_main.o ipa_power.o ipa_reg.o ipa_mem.o \
 				ipa_table.o ipa_interrupt.o gsi.o gsi_reg.o \
 				ipa_trans.o ipa_gsi.o ipa_smp2p.o ipa_uc.o \
-				ipa_endpoint.o ipa_cmd.o ipa_modem.o \
+				ipa_endpoint.o ipa_cmd.o ipa_modem.o bam.o \
 				ipa_resource.o ipa_qmi.o ipa_qmi_msg.o \
 				ipa_sysfs.o
 
diff --git a/drivers/net/ipa/ipa_data.h b/drivers/net/ipa/ipa_data.h
index 3eb9dc2ce339..15121d07e2c3 100644
--- a/drivers/net/ipa/ipa_data.h
+++ b/drivers/net/ipa/ipa_data.h
@@ -128,6 +128,7 @@ struct ipa_gsi_endpoint_data {
 	u8 channel_id;
 	u8 endpoint_id;
 	bool toward_ipa;
+	const char *channel_name;	/* used only for BAM DMA channels */
 
 	struct gsi_channel_data channel;
 	struct ipa_endpoint_data endpoint;
@@ -245,6 +246,8 @@ struct ipa_data {
 	const struct ipa_power_data *power_data;
 };
 
+extern const struct ipa_data ipa_data_v2_5;
+extern const struct ipa_data ipa_data_v2_6L;
 extern const struct ipa_data ipa_data_v3_1;
 extern const struct ipa_data ipa_data_v3_5_1;
 extern const struct ipa_data ipa_data_v4_2;
diff --git a/drivers/net/ipa/ipa_reg.c b/drivers/net/ipa/ipa_reg.c
index 30bd69f4c147..ef937fd09f02 100644
--- a/drivers/net/ipa/ipa_reg.c
+++ b/drivers/net/ipa/ipa_reg.c
@@ -16,6 +16,25 @@ static bool ipa_reg_id_valid(struct ipa *ipa, enum ipa_reg_id reg_id)
 	enum ipa_version version = ipa->version;
 
 	switch (reg_id) {
+	case COMP_SW_RESET:
+		return version <= IPA_VERSION_2_6L;
+
+	/* The vendor register header lists this under 2.6/2.6L only */
+	case V2_ENABLED_PIPES:
+		return version == IPA_VERSION_2_6L;
+
+	case CLKON_CFG:
+	case QSB_MAX_WRITES:
+	case QSB_MAX_READS:
+	case SRC_RSRC_GRP_01_RSRC_TYPE:
+	case SRC_RSRC_GRP_23_RSRC_TYPE:
+	case DST_RSRC_GRP_01_RSRC_TYPE:
+	case DST_RSRC_GRP_23_RSRC_TYPE:
+	case ENDP_INIT_NAT:
+	case ENDP_INIT_RSRC_GRP:
+	case ENDP_INIT_SEQ:
+		return version >= IPA_VERSION_3_0;
+
 	case FILT_ROUT_HASH_EN:
 		return version == IPA_VERSION_4_2;
 
@@ -61,21 +80,13 @@ static bool ipa_reg_id_valid(struct ipa *ipa, enum ipa_reg_id reg_id)
 		return version >= IPA_VERSION_3_1;
 
 	case COMP_CFG:
-	case CLKON_CFG:
 	case ROUTE:
 	case SHARED_MEM_SIZE:
-	case QSB_MAX_WRITES:
-	case QSB_MAX_READS:
 	case STATE_AGGR_ACTIVE:
 	case LOCAL_PKT_PROC_CNTXT:
 	case AGGR_FORCE_CLOSE:
-	case SRC_RSRC_GRP_01_RSRC_TYPE:
-	case SRC_RSRC_GRP_23_RSRC_TYPE:
-	case DST_RSRC_GRP_01_RSRC_TYPE:
-	case DST_RSRC_GRP_23_RSRC_TYPE:
 	case ENDP_INIT_CTRL:
 	case ENDP_INIT_CFG:
-	case ENDP_INIT_NAT:
 	case ENDP_INIT_HDR:
 	case ENDP_INIT_HDR_EXT:
 	case ENDP_INIT_HDR_METADATA_MASK:
@@ -84,8 +95,6 @@ static bool ipa_reg_id_valid(struct ipa *ipa, enum ipa_reg_id reg_id)
 	case ENDP_INIT_HOL_BLOCK_EN:
 	case ENDP_INIT_HOL_BLOCK_TIMER:
 	case ENDP_INIT_DEAGGR:
-	case ENDP_INIT_RSRC_GRP:
-	case ENDP_INIT_SEQ:
 	case ENDP_STATUS:
 	case IPA_IRQ_STTS:
 	case IPA_IRQ_EN:
@@ -110,6 +119,10 @@ const struct reg *ipa_reg(struct ipa *ipa, enum ipa_reg_id reg_id)
 static const struct regs *ipa_regs(enum ipa_version version)
 {
 	switch (version) {
+	case IPA_VERSION_2_5:
+		return &ipa_regs_v2_5;
+	case IPA_VERSION_2_6L:
+		return &ipa_regs_v2_6L;
 	case IPA_VERSION_3_1:
 		return &ipa_regs_v3_1;
 	case IPA_VERSION_3_5_1:
diff --git a/drivers/net/ipa/ipa_reg.h b/drivers/net/ipa/ipa_reg.h
index 61b7c441ae95..b165ccf27a01 100644
--- a/drivers/net/ipa/ipa_reg.h
+++ b/drivers/net/ipa/ipa_reg.h
@@ -53,6 +53,7 @@ struct ipa;
 /* enum ipa_reg_id - IPA register IDs */
 enum ipa_reg_id {
 	COMP_CFG,
+	COMP_SW_RESET,				/* IPA v2.x */
 	CLKON_CFG,
 	ROUTE,
 	SHARED_MEM_SIZE,
@@ -68,6 +69,7 @@ enum ipa_reg_id {
 	COUNTER_CFG,					/* Not IPA v4.5+ */
 	IPA_TX_CFG,					/* IPA v3.5+ */
 	FLAVOR_0,					/* IPA v3.5+ */
+	V2_ENABLED_PIPES,				/* IPA v2.x */
 	IDLE_INDICATION_CFG,				/* IPA v3.5+ */
 	QTIME_TIMESTAMP_CFG,				/* IPA v4.5+ */
 	TIMERS_XO_CLK_DIV_CFG,				/* IPA v4.5+ */
@@ -629,6 +631,8 @@ enum ipa_reg_ipa_irq_uc_field_id {
 	UC_INTR,
 };
 
+extern const struct regs ipa_regs_v2_5;
+extern const struct regs ipa_regs_v2_6L;
 extern const struct regs ipa_regs_v3_1;
 extern const struct regs ipa_regs_v3_5_1;
 extern const struct regs ipa_regs_v4_2;
diff --git a/drivers/net/ipa/reg/ipa_reg-v2.5.c b/drivers/net/ipa/reg/ipa_reg-v2.5.c
new file mode 100644
index 000000000000..2f5518766d77
--- /dev/null
+++ b/drivers/net/ipa/reg/ipa_reg-v2.5.c
@@ -0,0 +1,240 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/* Copyright (C) 2022-2024 Linaro Ltd. */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/types.h>
+
+#include "../ipa_reg.h"
+#include "../ipa_version.h"
+
+static const u32 reg_comp_cfg_fmask[] = {
+	[COMP_CFG_ENABLE]				= BIT(0),
+	[GSI_SNOC_BYPASS_DIS]				= BIT(1),
+	[GEN_QMB_0_SNOC_BYPASS_DIS]			= BIT(2),
+	[GEN_QMB_1_SNOC_BYPASS_DIS]			= BIT(3),
+	[IPA_DCMP_FAST_CLK_EN]				= BIT(4),
+						/* Bits 5-31 reserved */
+};
+
+REG_FIELDS(COMP_CFG, comp_cfg, 0x00000038);
+
+/* Software reset and endpoint availability registers (IPA v2.x) */
+REG(COMP_SW_RESET, comp_sw_reset, 0x0000003c);
+
+REG(V2_ENABLED_PIPES, v2_enabled_pipes, 0x000005dc);
+
+static const u32 reg_route_fmask[] = {
+	[ROUTE_DIS]					= BIT(0),
+	[ROUTE_DEF_PIPE]				= GENMASK(5, 1),
+	[ROUTE_DEF_HDR_TABLE]				= BIT(6),
+	[ROUTE_DEF_HDR_OFST]				= GENMASK(16, 7),
+	[ROUTE_FRAG_DEF_PIPE]				= GENMASK(21, 17),
+						/* Bits 22-23 reserved */
+	[ROUTE_DEF_RETAIN_HDR]				= BIT(24),
+						/* Bits 25-31 reserved */
+};
+
+REG_FIELDS(ROUTE, route, 0x00000044);
+
+static const u32 reg_shared_mem_size_fmask[] = {
+	[MEM_SIZE]					= GENMASK(15, 0),
+	[MEM_BADDR]					= GENMASK(31, 16),
+};
+
+REG_FIELDS(SHARED_MEM_SIZE, shared_mem_size, 0x00000050);
+
+/* Valid bits defined by ipa->available */
+REG_STRIDE(STATE_AGGR_ACTIVE, state_aggr_active, 0x0000010c, 0x0004);
+
+REG(IPA_BCR, ipa_bcr, 0x000005b0);
+
+static const u32 reg_local_pkt_proc_cntxt_fmask[] = {
+	[IPA_BASE_ADDR]					= GENMASK(16, 0),
+						/* Bits 17-31 reserved */
+};
+
+/* Offset must be a multiple of 8 */
+REG_FIELDS(LOCAL_PKT_PROC_CNTXT, local_pkt_proc_cntxt, 0x000005e0);
+
+/* Valid bits defined by ipa->available */
+REG_STRIDE(AGGR_FORCE_CLOSE, aggr_force_close, 0x000001ec, 0x0004);
+
+static const u32 reg_counter_cfg_fmask[] = {
+	[EOT_COAL_GRANULARITY]				= GENMASK(3, 0),
+	[AGGR_GRANULARITY]				= GENMASK(8, 4),
+						/* Bits 5-31 reserved */
+};
+
+REG_FIELDS(COUNTER_CFG, counter_cfg, 0x000005e8);
+
+static const u32 reg_endp_init_ctrl_fmask[] = {
+	[ENDP_SUSPEND]					= BIT(0),
+	[ENDP_DELAY]					= BIT(1),
+						/* Bits 2-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_CTRL, endp_init_ctrl, 0x00000070, 0x0004);
+
+static const u32 reg_endp_init_cfg_fmask[] = {
+	[FRAG_OFFLOAD_EN]				= BIT(0),
+	[CS_OFFLOAD_EN]					= GENMASK(2, 1),
+	[CS_METADATA_HDR_OFFSET]			= GENMASK(6, 3),
+						/* Bit 7 reserved */
+	[CS_GEN_QMB_MASTER_SEL]				= BIT(8),
+						/* Bits 9-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_CFG, endp_init_cfg, 0x000000c0, 0x0004);
+
+static const u32 reg_endp_init_hdr_fmask[] = {
+	[HDR_LEN]					= GENMASK(5, 0),
+	[HDR_OFST_METADATA_VALID]			= BIT(6),
+	[HDR_OFST_METADATA]				= GENMASK(12, 7),
+	[HDR_ADDITIONAL_CONST_LEN]			= GENMASK(18, 13),
+	[HDR_OFST_PKT_SIZE_VALID]			= BIT(19),
+	[HDR_OFST_PKT_SIZE]				= GENMASK(25, 20),
+	[HDR_A5_MUX]					= BIT(26),
+	[HDR_LEN_INC_DEAGG_HDR]				= BIT(27),
+	[HDR_METADATA_REG_VALID]			= BIT(28),
+						/* Bits 29-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HDR, endp_init_hdr, 0x00000170, 0x0004);
+
+static const u32 reg_endp_init_hdr_ext_fmask[] = {
+	[HDR_ENDIANNESS]				= BIT(0),
+	[HDR_TOTAL_LEN_OR_PAD_VALID]			= BIT(1),
+	[HDR_TOTAL_LEN_OR_PAD]				= BIT(2),
+	[HDR_PAYLOAD_LEN_INC_PADDING]			= BIT(3),
+	[HDR_TOTAL_LEN_OR_PAD_OFFSET]			= GENMASK(9, 4),
+	[HDR_PAD_TO_ALIGNMENT]				= GENMASK(13, 10),
+						/* Bits 14-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HDR_EXT, endp_init_hdr_ext, 0x000001c0, 0x0004);
+
+REG_STRIDE(ENDP_INIT_HDR_METADATA_MASK, endp_init_hdr_metadata_mask,
+	   0x00000220, 0x0004);
+
+static const u32 reg_endp_init_mode_fmask[] = {
+	[ENDP_MODE]					= GENMASK(2, 0),
+						/* Bit 3 reserved */
+	[DEST_PIPE_INDEX]				= GENMASK(8, 4),
+						/* Bits 9-11 reserved */
+	[BYTE_THRESHOLD]				= GENMASK(27, 12),
+	[PIPE_REPLICATION_EN]				= BIT(28),
+	[PAD_EN]					= BIT(29),
+	[HDR_FTCH_DISABLE]				= BIT(30),
+						/* Bit 31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_MODE, endp_init_mode, 0x000002c0, 0x0004);
+
+static const u32 reg_endp_init_aggr_fmask[] = {
+	[AGGR_EN]					= GENMASK(1, 0),
+	[AGGR_TYPE]					= GENMASK(4, 2),
+	[BYTE_LIMIT]					= GENMASK(9, 5),
+	[TIME_LIMIT]					= GENMASK(14, 10),
+	[PKT_LIMIT]					= GENMASK(20, 15),
+	[SW_EOF_ACTIVE]					= BIT(21),
+	[FORCE_CLOSE]					= BIT(22),
+						/* Bit 23 reserved */
+	[HARD_BYTE_LIMIT_EN]				= BIT(24),
+						/* Bits 25-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_AGGR, endp_init_aggr, 0x00000320, 0x0004);
+
+static const u32 reg_endp_init_hol_block_en_fmask[] = {
+	[HOL_BLOCK_EN]					= BIT(0),
+						/* Bits 1-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HOL_BLOCK_EN, endp_init_hol_block_en,
+		  0x000003c0, 0x0004);
+
+/* Entire register is a tick count */
+static const u32 reg_endp_init_hol_block_timer_fmask[] = {
+	[TIMER_BASE_VALUE]				= GENMASK(31, 0),
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HOL_BLOCK_TIMER, endp_init_hol_block_timer,
+		  0x00000420, 0x0004);
+
+static const u32 reg_endp_init_deaggr_fmask[] = {
+	[DEAGGR_HDR_LEN]				= GENMASK(5, 0),
+	[SYSPIPE_ERR_DETECTION]				= BIT(6),
+	[PACKET_OFFSET_VALID]				= BIT(7),
+	[PACKET_OFFSET_LOCATION]			= GENMASK(13, 8),
+	[IGNORE_MIN_PKT_ERR]				= BIT(14),
+						/* Bit 15 reserved */
+	[MAX_PACKET_LEN]				= GENMASK(31, 16),
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_DEAGGR, endp_init_deaggr, 0x00000470, 0x0004);
+
+static const u32 reg_endp_status_fmask[] = {
+	[STATUS_EN]					= BIT(0),
+	[STATUS_ENDP]					= GENMASK(5, 1),
+						/* Bits 6-7 reserved */
+	[STATUS_LOCATION]				= BIT(8),
+						/* Bits 9-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_STATUS, endp_status, 0x000004c0, 0x0004);
+
+/* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
+REG(IPA_IRQ_STTS, ipa_irq_stts, 0x00001008 + 0x1000 * GSI_EE_AP);
+
+/* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
+REG(IPA_IRQ_EN, ipa_irq_en, 0x0000100c + 0x1000 * GSI_EE_AP);
+
+/* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
+REG(IPA_IRQ_CLR, ipa_irq_clr, 0x00001010 + 0x1000 * GSI_EE_AP);
+
+static const u32 reg_ipa_irq_uc_fmask[] = {
+	[UC_INTR]					= BIT(0),
+						/* Bits 1-31 reserved */
+};
+
+REG_FIELDS(IPA_IRQ_UC, ipa_irq_uc, 0x0000101c + 0x1000 * GSI_EE_AP);
+
+/* Valid bits defined by ipa->available */
+REG_STRIDE(IRQ_SUSPEND_INFO, irq_suspend_info,
+	   0x00001098 + 0x1000 * GSI_EE_AP, 0x0004);
+
+static const struct reg *reg_array[] = {
+	[COMP_CFG]			= &reg_comp_cfg,
+	[COMP_SW_RESET]			= &reg_comp_sw_reset,
+	[V2_ENABLED_PIPES]		= &reg_v2_enabled_pipes,
+	[ROUTE]				= &reg_route,
+	[SHARED_MEM_SIZE]		= &reg_shared_mem_size,
+	[STATE_AGGR_ACTIVE]		= &reg_state_aggr_active,
+	[IPA_BCR]			= &reg_ipa_bcr,
+	[LOCAL_PKT_PROC_CNTXT]		= &reg_local_pkt_proc_cntxt,
+	[AGGR_FORCE_CLOSE]		= &reg_aggr_force_close,
+	[COUNTER_CFG]			= &reg_counter_cfg,
+	[ENDP_INIT_CTRL]		= &reg_endp_init_ctrl,
+	[ENDP_INIT_CFG]			= &reg_endp_init_cfg,
+	[ENDP_INIT_HDR]			= &reg_endp_init_hdr,
+	[ENDP_INIT_HDR_EXT]		= &reg_endp_init_hdr_ext,
+	[ENDP_INIT_HDR_METADATA_MASK]	= &reg_endp_init_hdr_metadata_mask,
+	[ENDP_INIT_MODE]		= &reg_endp_init_mode,
+	[ENDP_INIT_AGGR]		= &reg_endp_init_aggr,
+	[ENDP_INIT_HOL_BLOCK_EN]	= &reg_endp_init_hol_block_en,
+	[ENDP_INIT_HOL_BLOCK_TIMER]	= &reg_endp_init_hol_block_timer,
+	[ENDP_INIT_DEAGGR]		= &reg_endp_init_deaggr,
+	[ENDP_STATUS]			= &reg_endp_status,
+	[IPA_IRQ_STTS]			= &reg_ipa_irq_stts,
+	[IPA_IRQ_EN]			= &reg_ipa_irq_en,
+	[IPA_IRQ_CLR]			= &reg_ipa_irq_clr,
+	[IPA_IRQ_UC]			= &reg_ipa_irq_uc,
+	[IRQ_SUSPEND_INFO]		= &reg_irq_suspend_info,
+};
+
+const struct regs ipa_regs_v2_5 = {
+	.reg_count	= ARRAY_SIZE(reg_array),
+	.reg		= reg_array,
+};
diff --git a/drivers/net/ipa/reg/ipa_reg-v2.6L.c b/drivers/net/ipa/reg/ipa_reg-v2.6L.c
new file mode 100644
index 000000000000..f3635acdf1c7
--- /dev/null
+++ b/drivers/net/ipa/reg/ipa_reg-v2.6L.c
@@ -0,0 +1,240 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/* Copyright (C) 2022-2024 Linaro Ltd. */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/types.h>
+
+#include "../ipa_reg.h"
+#include "../ipa_version.h"
+
+static const u32 reg_comp_cfg_fmask[] = {
+	[COMP_CFG_ENABLE]				= BIT(0),
+	[GSI_SNOC_BYPASS_DIS]				= BIT(1),
+	[GEN_QMB_0_SNOC_BYPASS_DIS]			= BIT(2),
+	[GEN_QMB_1_SNOC_BYPASS_DIS]			= BIT(3),
+	[IPA_DCMP_FAST_CLK_EN]				= BIT(4),
+						/* Bits 5-31 reserved */
+};
+
+REG_FIELDS(COMP_CFG, comp_cfg, 0x00000038);
+
+/* Software reset and endpoint availability registers (IPA v2.x) */
+REG(COMP_SW_RESET, comp_sw_reset, 0x0000003c);
+
+REG(V2_ENABLED_PIPES, v2_enabled_pipes, 0x000005dc);
+
+static const u32 reg_route_fmask[] = {
+	[ROUTE_DIS]					= BIT(0),
+	[ROUTE_DEF_PIPE]				= GENMASK(5, 1),
+	[ROUTE_DEF_HDR_TABLE]				= BIT(6),
+	[ROUTE_DEF_HDR_OFST]				= GENMASK(16, 7),
+	[ROUTE_FRAG_DEF_PIPE]				= GENMASK(21, 17),
+						/* Bits 22-23 reserved */
+	[ROUTE_DEF_RETAIN_HDR]				= BIT(24),
+						/* Bits 25-31 reserved */
+};
+
+REG_FIELDS(ROUTE, route, 0x00000044);
+
+static const u32 reg_shared_mem_size_fmask[] = {
+	[MEM_SIZE]					= GENMASK(15, 0),
+	[MEM_BADDR]					= GENMASK(31, 16),
+};
+
+REG_FIELDS(SHARED_MEM_SIZE, shared_mem_size, 0x00000050);
+
+/* Valid bits defined by ipa->available */
+REG_STRIDE(STATE_AGGR_ACTIVE, state_aggr_active, 0x0000010c, 0x0004);
+
+REG(IPA_BCR, ipa_bcr, 0x000005b0);
+
+static const u32 reg_local_pkt_proc_cntxt_fmask[] = {
+	[IPA_BASE_ADDR]					= GENMASK(16, 0),
+						/* Bits 17-31 reserved */
+};
+
+/* Offset must be a multiple of 8 */
+REG_FIELDS(LOCAL_PKT_PROC_CNTXT, local_pkt_proc_cntxt, 0x000005e0);
+
+/* Valid bits defined by ipa->available */
+REG_STRIDE(AGGR_FORCE_CLOSE, aggr_force_close, 0x000001ec, 0x0004);
+
+static const u32 reg_counter_cfg_fmask[] = {
+	[EOT_COAL_GRANULARITY]				= GENMASK(3, 0),
+	[AGGR_GRANULARITY]				= GENMASK(8, 4),
+						/* Bits 5-31 reserved */
+};
+
+REG_FIELDS(COUNTER_CFG, counter_cfg, 0x000005e8);
+
+static const u32 reg_endp_init_ctrl_fmask[] = {
+	[ENDP_SUSPEND]					= BIT(0),
+	[ENDP_DELAY]					= BIT(1),
+						/* Bits 2-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_CTRL, endp_init_ctrl, 0x00000070, 0x0004);
+
+static const u32 reg_endp_init_cfg_fmask[] = {
+	[FRAG_OFFLOAD_EN]				= BIT(0),
+	[CS_OFFLOAD_EN]					= GENMASK(2, 1),
+	[CS_METADATA_HDR_OFFSET]			= GENMASK(6, 3),
+						/* Bit 7 reserved */
+	[CS_GEN_QMB_MASTER_SEL]				= BIT(8),
+						/* Bits 9-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_CFG, endp_init_cfg, 0x000000c0, 0x0004);
+
+static const u32 reg_endp_init_hdr_fmask[] = {
+	[HDR_LEN]					= GENMASK(5, 0),
+	[HDR_OFST_METADATA_VALID]			= BIT(6),
+	[HDR_OFST_METADATA]				= GENMASK(12, 7),
+	[HDR_ADDITIONAL_CONST_LEN]			= GENMASK(18, 13),
+	[HDR_OFST_PKT_SIZE_VALID]			= BIT(19),
+	[HDR_OFST_PKT_SIZE]				= GENMASK(25, 20),
+	[HDR_A5_MUX]					= BIT(26),
+	[HDR_LEN_INC_DEAGG_HDR]				= BIT(27),
+	[HDR_METADATA_REG_VALID]			= BIT(28),
+						/* Bits 29-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HDR, endp_init_hdr, 0x00000170, 0x0004);
+
+static const u32 reg_endp_init_hdr_ext_fmask[] = {
+	[HDR_ENDIANNESS]				= BIT(0),
+	[HDR_TOTAL_LEN_OR_PAD_VALID]			= BIT(1),
+	[HDR_TOTAL_LEN_OR_PAD]				= BIT(2),
+	[HDR_PAYLOAD_LEN_INC_PADDING]			= BIT(3),
+	[HDR_TOTAL_LEN_OR_PAD_OFFSET]			= GENMASK(9, 4),
+	[HDR_PAD_TO_ALIGNMENT]				= GENMASK(13, 10),
+						/* Bits 14-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HDR_EXT, endp_init_hdr_ext, 0x000001c0, 0x0004);
+
+REG_STRIDE(ENDP_INIT_HDR_METADATA_MASK, endp_init_hdr_metadata_mask,
+	   0x00000220, 0x0004);
+
+static const u32 reg_endp_init_mode_fmask[] = {
+	[ENDP_MODE]					= GENMASK(2, 0),
+						/* Bit 3 reserved */
+	[DEST_PIPE_INDEX]				= GENMASK(8, 4),
+						/* Bits 9-11 reserved */
+	[BYTE_THRESHOLD]				= GENMASK(27, 12),
+	[PIPE_REPLICATION_EN]				= BIT(28),
+	[PAD_EN]					= BIT(29),
+	[HDR_FTCH_DISABLE]				= BIT(30),
+						/* Bit 31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_MODE, endp_init_mode, 0x000002c0, 0x0004);
+
+static const u32 reg_endp_init_aggr_fmask[] = {
+	[AGGR_EN]					= GENMASK(1, 0),
+	[AGGR_TYPE]					= GENMASK(4, 2),
+	[BYTE_LIMIT]					= GENMASK(9, 5),
+	[TIME_LIMIT]					= GENMASK(14, 10),
+	[PKT_LIMIT]					= GENMASK(20, 15),
+	[SW_EOF_ACTIVE]					= BIT(21),
+	[FORCE_CLOSE]					= BIT(22),
+						/* Bit 23 reserved */
+	[HARD_BYTE_LIMIT_EN]				= BIT(24),
+						/* Bits 25-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_AGGR, endp_init_aggr, 0x00000320, 0x0004);
+
+static const u32 reg_endp_init_hol_block_en_fmask[] = {
+	[HOL_BLOCK_EN]					= BIT(0),
+						/* Bits 1-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HOL_BLOCK_EN, endp_init_hol_block_en,
+		  0x000003c0, 0x0004);
+
+/* Entire register is a tick count */
+static const u32 reg_endp_init_hol_block_timer_fmask[] = {
+	[TIMER_BASE_VALUE]				= GENMASK(31, 0),
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HOL_BLOCK_TIMER, endp_init_hol_block_timer,
+		  0x00000420, 0x0004);
+
+static const u32 reg_endp_init_deaggr_fmask[] = {
+	[DEAGGR_HDR_LEN]				= GENMASK(5, 0),
+	[SYSPIPE_ERR_DETECTION]				= BIT(6),
+	[PACKET_OFFSET_VALID]				= BIT(7),
+	[PACKET_OFFSET_LOCATION]			= GENMASK(13, 8),
+	[IGNORE_MIN_PKT_ERR]				= BIT(14),
+						/* Bit 15 reserved */
+	[MAX_PACKET_LEN]				= GENMASK(31, 16),
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_DEAGGR, endp_init_deaggr, 0x00000470, 0x0004);
+
+static const u32 reg_endp_status_fmask[] = {
+	[STATUS_EN]					= BIT(0),
+	[STATUS_ENDP]					= GENMASK(5, 1),
+						/* Bits 6-7 reserved */
+	[STATUS_LOCATION]				= BIT(8),
+						/* Bits 9-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_STATUS, endp_status, 0x000004c0, 0x0004);
+
+/* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
+REG(IPA_IRQ_STTS, ipa_irq_stts, 0x00001008 + 0x1000 * GSI_EE_AP);
+
+/* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
+REG(IPA_IRQ_EN, ipa_irq_en, 0x0000100c + 0x1000 * GSI_EE_AP);
+
+/* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
+REG(IPA_IRQ_CLR, ipa_irq_clr, 0x00001010 + 0x1000 * GSI_EE_AP);
+
+static const u32 reg_ipa_irq_uc_fmask[] = {
+	[UC_INTR]					= BIT(0),
+						/* Bits 1-31 reserved */
+};
+
+REG_FIELDS(IPA_IRQ_UC, ipa_irq_uc, 0x0000101c + 0x1000 * GSI_EE_AP);
+
+/* Valid bits defined by ipa->available */
+REG_STRIDE(IRQ_SUSPEND_INFO, irq_suspend_info,
+	   0x00001098 + 0x1000 * GSI_EE_AP, 0x0004);
+
+static const struct reg *reg_array[] = {
+	[COMP_CFG]			= &reg_comp_cfg,
+	[COMP_SW_RESET]			= &reg_comp_sw_reset,
+	[V2_ENABLED_PIPES]		= &reg_v2_enabled_pipes,
+	[ROUTE]				= &reg_route,
+	[SHARED_MEM_SIZE]		= &reg_shared_mem_size,
+	[STATE_AGGR_ACTIVE]		= &reg_state_aggr_active,
+	[IPA_BCR]			= &reg_ipa_bcr,
+	[LOCAL_PKT_PROC_CNTXT]		= &reg_local_pkt_proc_cntxt,
+	[AGGR_FORCE_CLOSE]		= &reg_aggr_force_close,
+	[COUNTER_CFG]			= &reg_counter_cfg,
+	[ENDP_INIT_CTRL]		= &reg_endp_init_ctrl,
+	[ENDP_INIT_CFG]			= &reg_endp_init_cfg,
+	[ENDP_INIT_HDR]			= &reg_endp_init_hdr,
+	[ENDP_INIT_HDR_EXT]		= &reg_endp_init_hdr_ext,
+	[ENDP_INIT_HDR_METADATA_MASK]	= &reg_endp_init_hdr_metadata_mask,
+	[ENDP_INIT_MODE]		= &reg_endp_init_mode,
+	[ENDP_INIT_AGGR]		= &reg_endp_init_aggr,
+	[ENDP_INIT_HOL_BLOCK_EN]	= &reg_endp_init_hol_block_en,
+	[ENDP_INIT_HOL_BLOCK_TIMER]	= &reg_endp_init_hol_block_timer,
+	[ENDP_INIT_DEAGGR]		= &reg_endp_init_deaggr,
+	[ENDP_STATUS]			= &reg_endp_status,
+	[IPA_IRQ_STTS]			= &reg_ipa_irq_stts,
+	[IPA_IRQ_EN]			= &reg_ipa_irq_en,
+	[IPA_IRQ_CLR]			= &reg_ipa_irq_clr,
+	[IPA_IRQ_UC]			= &reg_ipa_irq_uc,
+	[IRQ_SUSPEND_INFO]		= &reg_irq_suspend_info,
+};
+
+const struct regs ipa_regs_v2_6L = {
+	.reg_count	= ARRAY_SIZE(reg_array),
+	.reg		= reg_array,
+};

-- 
2.56.1

