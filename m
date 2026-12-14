Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.84.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797288617;
	b=fWYKfDzEYhNACHsU5aAIE2ZNXAjrp4a6niFkDZvE5ZvMezeLZ2GSDtxBBXCLCecRsQjv
	 zNchw1pORLQLurKuYjSt/Y+Bwl5VNuA/wP+GQEDd9YSgG5s9zaZqjV0LOlUG0+heWdIPR
	 XIDIG92EEsG8zHs1XAsJb4L8Z3ZK28ZnDTv/OUV5PdmYBBot1fN5KH2pYNeORU9eNzG9g
	 mYS+kkdE0wQZbhznRMnwS1zYhU9eCLLoRk/8MfTNeAg9xX7llfg9MkcR2oiXzX4WsfK6k
	 XgDHZBm6a6WaMg8EDrg4Uy3mXh0/V6bX8TPfbIGRE4+99Nzeba4k/rcZFRZBilEqhgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288617;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=TiI5WfVsA2kWiUuk3CngC8R9xJSfaSm5aHaKZyDvB9I=;
	b=G0GD5R6P03qsjGEZ1ubyJeesK+zWnem3nhL0qJVedIgZR9JYt5EG1DDPT3/RTiUIr9tK
	 Re1Kb04hUbH5H13seMAx6oZzoApb8VMOan1DlL3cCR0cvmpXLjEdPIDXNTN3r9oPe4XzP
	 HvGaZgugd8CxnQsi8eJ5vOGa/S2UBHf96waRbmWZmCnO/1O2HGSdqce2xYqH6SH1toT07
	 G7YvNoS0VFYGIbu9+T93qfK+2oVu3STCnN+QE96btJ0NnfXteGQQT8qOzOLxLjMqN5q1T
	 9mgYYFLZTOVUlpV4OVLsMMnp5O8/ukBn1VKF/vhl+FoxhTbsCSTYdDSP3Y5LqjBAVZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="ec/J0wBO";
	arc=fail smtp.remote-ip=52.101.84.37
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010037.outbound.protection.outlook.com [52.101.84.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2684606A32E
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 22:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2684606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ec/J0wBO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AuWwr+QnrXA3whNXNehw+17APNb5QLdP6BSDrSu/DYvF4oLCqkKXwMeA2valXXm61Yw9au7RYm+c1gOPfqc+oJY3qVY3PSuj6+ChjyxAd/G9zHudJsyqibWuqo22ouHpGZE+6RbjxsfEbGFd38WXadX3aj7OPT5JKeXozS/VsDfnEK4Ehjq5ouAlEN71/jgAmPg7+iBoo/5oChk7R2cUhEF20adO13MsU1+LyXgUuGmeStsslumiIDra9tVb4uZkNJLCq8pIKP258Kc+izGbHDSTemvRhiMk+kr1FG2p7D04lfU4hbsKoV7TN4a2D/F6ipeVZb0y3uM3aMYdgP4mUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qjj0a1AZTrcLJc8Lpwyg5tESHpLr433/IuWWtWgZMI0=;
 b=qDCXRV293aJH77gFrcEVM4Kp+yaF94zcwbaC+A+8+8r7arciBD9atwlCkXG9y9Kc0HYDzHZ9IFhvqGos3lv+UTK1+vgeND93qYlPv2V2NX83DcojP6dQdtOhHMZAenptdXVJaOBvHOuMgU9WzUz9jVxz0FV7ztQKUWchZ8Q7z2vJxw5A15N3zN+6PoD+k4W/UANjHiPQLzjINqzuLjBMSX/oP0HV3EMFZiyZ1jAuLH/ouCfMdYMv404jnjFmjPepsZRkjRBfza8PnVXGrbiXkq8MUjhyYRPro48q6FOhRyu8OuN4mbABYj8DGzAKVIuOcPxxoX4dhcwOkqPGU71JlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qjj0a1AZTrcLJc8Lpwyg5tESHpLr433/IuWWtWgZMI0=;
 b=ec/J0wBOyHCJs+813u7eJk6laU3eI0BM6+8R0OEKuilGAkAJUhZsyqJ0sK7M/G1yRa7qETlxhAsiuU6rqFjietcu3YQ8FtsgiCRg6kZ9UbLrFcTDZWNF61TJm0BSarhvpo1imobM0gQUYQNzbKl3uwLkyadZCvaSgcUH2wEXZA8peTizRYpBf45lkSxs2aoa0/lE3sBIyaBOn7IIFxPqzBIKP2FmjPP1J5P5eUyi+LuDIIYZVTOTk568JtrQ6OicW5YLXgtRtYHCGU4jdnE12xoC+a0vG/Y18xCNGCjhVBGi48sZBCuK6lnr4Kdj1UEy3+utRivWa//5k2Fql2jlzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB8PR04MB6986.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 22:50:12 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 22:50:12 +0000
Date: Mon, 14 Dec 2026 17:50:05 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Amelie Delaunay <amelie.delaunay@foss.st.com>,
	dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH v3 3/4] dmaengine: stm32-dma3: validate LLI pool
 allocations and fix cleanup
Message-ID: <ayBynQQvlOVY5lu5@lizhi-Precision-Tower-5810>
References: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
 <20261208-dma3-fixes-v3-3-72c3911f23a4@foss.st.com>
 <sashiko-outbox-257037@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-257037@kernel.org>
X-ClientProxiedBy: PH8PR22CA0001.namprd22.prod.outlook.com
 (2603:10b6:510:2d1::16) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB8PR04MB6986:EE_
X-MS-PublicTrafficType: Email
client-request-id: 201fc934-5079-40bc-aaa6-2b8875d8156c
request-id: fd94ba13-a62c-42ce-de55-08df5a349cb8
X-MS-Office365-Filtering-Correlation-Id: fd94ba13-a62c-42ce-de55-08df5a349cb8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|19092799006|18002099003|22082099003|261021121427099003|10067099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|261022075727099003|261026140227099003|261022105027099003|261022113327099003|261009223027099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	9IKO8j254oSar0urIzObjepx4T9BoRBoIgiPjlkWEVl10xB2h8sfdmZ579vt4D5h0GBGeWdniKOKIzBVa0rh0hGy9rLspSD3ePVCur8EkNsmc8DXyzaN442wqZL9Dwakryx3Q/SHNeIRzd95n2129+l2YVUreSrG9EPDLxVOGdWOVkzS+VoDnhRnMzkBV0Z0ImJv8cUZIkl8TLcuMYe2ekJNDYmSnNjt7toyQ/pwUvkkdWsayzlOCvqkwFqAUbpllQOU758aeh5C8R0yH4ZACp0r/pX3A71khZEhvnvmroijYSoJqNYha6+XRbs71sOPJBC12SQnkFefbawlosn5qQdN0JNhgGJiMbhKuf+Uc+l/CLzT4klwHX1+s6rxGEqtxvcyqPaGqvRwPAO9k3tFWzPoRalXWCrjivW02TnN7DuCPSgvdV/XKDvXLaNwxhT6mXXRL8A46UUXK7AY+CXXONx09EzL8t/XiVvgFyJTlc7uY7q/ATrOibgaDhfNQC8ukxjCvY7emyuuMbn9kB4HkOnyScXYAgl+pKvndOc5JHsYARyZOd93+lGpjUEICbYO3prXqHy29qgofol/Pt2xznzo3BqdFQ+LXUA2D+wB6Zc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(19092799006)(18002099003)(22082099003)(261021121427099003)(10067099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261022105027099003)(261022113327099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?t6KwTIgMcpEfip4IxGa0VSuyvKNPTka+b1FDVPRiV5FCu94bY0Z7zgUfpl?=
 =?iso-8859-1?Q?9dAQXxRmbekHiLRO+X9lPJdXfh428lCNvqd4F79KvR2HrX6jVG1RJMrY5j?=
 =?iso-8859-1?Q?QvSUhydilCuK3FZxGCAe6rzjZkbLBipiEBS/YgwoXI/qdMunSkmk7TRL0A?=
 =?iso-8859-1?Q?IncfcjYGbCV/yoxK7LFcaLKUDFMgBRP96FDy8BLfhZ9qHEGeIYu2OGWGCY?=
 =?iso-8859-1?Q?fNCJLeFGxueyzCV3Tlw/mhZGrPV1cFf4UpDePJE5eQKDlyLb9RhkymY40F?=
 =?iso-8859-1?Q?DuFuGmkOWx9F2yk4fHuIYnlX40dVjfgR2JFlOJQre6qdAVhXLVm/znE3En?=
 =?iso-8859-1?Q?Ha8jzN2qmGr2ohu/JxtESVmEZzqUkDxphTV3FvC2rceTwzFWKJlGQJ6J58?=
 =?iso-8859-1?Q?mUD8ZLXH0zZUkgNmSkmnAa0N/ge37kNuPwkskLqGf9qWTvzqC3i1Z3NmIG?=
 =?iso-8859-1?Q?K8cMet048YUqm6Jjz5DAevrSSd0fyTrNUaKU+PzPSqQU9M4Pz7KcKAnMKg?=
 =?iso-8859-1?Q?bxydZCchFj6hjCrgD8N1VNrj3mabh88xLCDeW71xWu8dhBKhiJCs48wVgn?=
 =?iso-8859-1?Q?is+GGQcK5TQo/kwJz6++YkQdr29Or1XYYdzDI+BxviOMEz5rlu/23rC4GI?=
 =?iso-8859-1?Q?WIg8JW4nb3HanetN+6kfgAqISJpLGmLgi+l5LjgibH2W0kYTOyDFKn17aA?=
 =?iso-8859-1?Q?N08Drcav1YLKAoI0OP15jmA66mRKfh1Y6bJ41U4vBKCE17UMdn796X14nA?=
 =?iso-8859-1?Q?+n9NcXzZ1XMhmkWITdnjcUOSlqPIW/1/d0BgAPhspJfH0MP507/SevD3Py?=
 =?iso-8859-1?Q?eV9GpYTu+zbzaWRyNXU6U3n0Xfotnf2JlGpvR0j9/sOuOulEThuJGUuCgp?=
 =?iso-8859-1?Q?0yN7O/A+ytMXHkJfkySDXeAzROp9ATE2OjNe7vo129Mutsk9eFtNZ4DoWR?=
 =?iso-8859-1?Q?BDA3wTZfNhO+Yf4Xmy0W+aLKFIqrYB6/WwCI9shKPV+b3h9Mm3GPVBWvFO?=
 =?iso-8859-1?Q?8r6yRZchhvbagVINbEtiCr5KhyqyJEbUY2kVJV+qI3kdSZVwPLcYwmqaau?=
 =?iso-8859-1?Q?AF52lmK7il4goOZUAJlvqSWBxpbmcOYYYIfv7HXYEoFWICb0fYF1u4EgRs?=
 =?iso-8859-1?Q?EuJf4+spcHI7ASX/kgtxuZQb/gY5L7NACyYFVWk0C/l0K7tzJgsIV0iz2i?=
 =?iso-8859-1?Q?oDkcjSIqzUa1lLyEFbYpePsIeG3bJ1UDFFcqTAQtUlTBs3Fr91ue6z+Br+?=
 =?iso-8859-1?Q?oFtcqhIfcTKsIFFw4JlABdI09Dyt+ZbbtT8XZKFzE6Fut7r8TOyfltuxU6?=
 =?iso-8859-1?Q?X49WY+UjOeTHb5i7NL/iZAE1WezAalJsUKjJGZM/X1glpSRb8Mx2a0E1Zh?=
 =?iso-8859-1?Q?F1xjqx3KXfS/nkAyLBAFsM1YMtX4Ea8VOOelOXAVzuuq2oqZn7W0RUhWkg?=
 =?iso-8859-1?Q?+f71sBlz5L9QpwjewlQE18Ilkd22MZ/XVs1nlALTVDm0XUvucfYk/IZ8hc?=
 =?iso-8859-1?Q?wf6OrbccX/w6WK9KkIVGr+SXT5X/xrbaIBKNn595lFNnT8PR5noX9cUKai?=
 =?iso-8859-1?Q?lOShycTXRUXE4z5b3lCtVkgSDmkKb+EGw90NvtcaM1X1js8ZDlEtyJQUai?=
 =?iso-8859-1?Q?LbVulgoquwG5gMNJau6hb/PgdRcxi3uX1VW9ws5UUmnaMVydwA7RUu/L39?=
 =?iso-8859-1?Q?dVDZ/OA0DmqjRJ5dQYkW68RkeB6UFcWRXVq136fUhvhdyXNu3oPk+rJ91c?=
 =?iso-8859-1?Q?W8BZ05OuePn77xmzE/1KK3lFFtVKczN3lbh5eO7wJavy8HN0vMcuumUwlA?=
 =?iso-8859-1?Q?6KRDbteRzBjEk9lgWsi3Pj7RyCSRpVMIfYq2b/wyY//CWxbeQbqt?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd94ba13-a62c-42ce-de55-08df5a349cb8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:50:12.4862
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uO38jIb/StqIRWgWAoCGX9P2AO4IX0TdqmUhy0gaAjVYkYixDo3tHlC02zhP6AY5UTq+eY6lgA0XVQ72wklFTI8q21ZY6gXqAjRL5rov1Hip5kK4/y2vJuVrXOfvqBW9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6986

On Tue, Dec 08, 2026 at 04:33:56PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] dmaengine: stm32-dma3: window check wedges LIFO lli_pool and
>   breaks >128 LLIs
> --
>
> commit 4de97994c69cec1a46af746dcbb5e9a3cb3d9232
> Author: Amelie Delaunay <amelie.delaunay@foss.st.com>
>
> dmaengine: stm32-dma3: validate LLI pool allocations and fix cleanup
>
> This patch checks that all hardware descriptors allocated for a linked
> list in stm32_dma3_chan_desc_alloc() fall in the same 64 KiB CLBAR_LBA
> window, updates the error path to free the descriptor that failed the
> check, and simplifies swdesc->ccr initialization.
>
> > diff --git a/drivers/dma/stm32/stm32-dma3.c b/drivers/dma/stm32/stm32-dma3.c
> > index f7e3ad61c8237..afd6b61cbecdc 100644
> > --- a/drivers/dma/stm32/stm32-dma3.c
> > +++ b/drivers/dma/stm32/stm32-dma3.c
>
> [ ... ]
>
> > @@ -419,18 +420,38 @@ static struct stm32_dma3_swdesc *stm32_dma3_chan_desc_alloc(struct stm32_dma3_ch
> >  							&swdesc->lli[i].hwdesc_addr);
> >  		if (!swdesc->lli[i].hwdesc)
> >  			goto err_pool_free;
> > +
> > +		last_alloc_idx = i;
> > +
> > +		if (i == 0) {
> > +			base_addr = swdesc->lli[0].hwdesc_addr & CLBAR_LBA;
> > +			continue;
> > +		}
> > +
> > +		/*
> > +		 * dma_pool boundary=SZ_64K only guarantees that one allocation does not span a 64KB
> > +		 * boundary. It does not guarantee that all allocations of a given linked-list land
> > +		 * in the same 64KB address window required by CLBAR/CLLR addressing.
> > +		 */
> > +		if (base_addr != (swdesc->lli[i].hwdesc_addr & CLBAR_LBA)) {
> > +			dev_err(vchan_chan_dev(&chan->vchan), "LLI crosses a 64KB window (%pad)\n",
> > +				&swdesc->lli[i].hwdesc_addr);
> > +			goto err_pool_free;
> > +		}
> >  	}
> > -	swdesc->ccr = 0;
> >
> >  	/* Set LL allocated port */
> > -	swdesc->ccr &= ~CCR_LAP;
> > +	swdesc->ccr = FIELD_PREP(CCR_LAP, 0);
> >
> >  	return swdesc;
> >
> >  err_pool_free:
> >  	dev_err(vchan_chan_dev(&chan->vchan), "Failed to alloc descriptors\n");
> > -	while (--i >= 0)
> > -		dma_pool_free(chan->lli_pool, swdesc->lli[i].hwdesc, swdesc->lli[i].hwdesc_addr);
> > +	while (last_alloc_idx >= 0) {
> > +		dma_pool_free(chan->lli_pool, swdesc->lli[last_alloc_idx].hwdesc,
> > +			      swdesc->lli[last_alloc_idx].hwdesc_addr);
> > +		last_alloc_idx--;
> > +	}
> >  	kfree(swdesc);
> >
> >  	return NULL;
>
> [Severity: High]
> Can this window check and reverse-order rollback wedge chan->lli_pool on
> 4 KiB page kernels and break valid transfers with more than 128
> descriptors?
>
> chan->lli_pool uses 32-byte blocks, which dma_pool_create_node() backs
> with PAGE_SIZE pages (128 descriptors per page on 4 KiB kernels).  All
> free blocks across pages share a single LIFO freelist (pool->next_block),
> and backing pages stay in the pool until dma_pool_destroy().
>
> If k free blocks (1 <= k < count) from a page in window A sit at the head
> of pool->next_block while an active or reused descriptor holds the rest
> of that page, index k gets a block from window B and jumps to
> err_pool_free.
>
> Freeing last_alloc_idx down to 0 pushes the window-B block first and the
> k window-A blocks back on top, restoring the exact failing prefix.  Every
> retry with count > k then fails with two unratelimited dev_err() messages
> until smaller transfers drain the prefix or the channel is released.
>
> Separately, stm32_dma3_chan_desc_alloc() permits up to CLLR_LA / 32
> (2047) descriptors, so any transfer needing more than 128 descriptors
> must span multiple 4 KiB pool pages and will fail whenever two of those
> pages land in different 64 KiB windows.
>
> Allocating each linked list as a single contiguous coherent buffer (or
> backing the pool with a 64 KiB allocation) would keep all descriptors in
> one window without poisoning a shared LIFO pool.

If your hardware have such limitaion, I suggest this method to fix this
problem, alloc a 64k/4k a single contiguous coherent buffer when alloc
dma-chan. reject all request when need more than 64k/4k descriptors.

Generally, needn't so many desc in real case.

Frank

>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com?part=3
