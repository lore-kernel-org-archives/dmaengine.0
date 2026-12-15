Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797373491;
	b=uVVau+08x1qUy32TTquIydRDpGsEIfDkfwBvOlgWago5tnItFpidIEv1gcGVvQu89GxM
	 l6sVU+0+ZbOP91gKI1vj3ca7fOXuEuu3tDI039493xwOwq3x0pz2NIHFu7NlpDoojl5mH
	 2BbSaFX+WyEZTRECadtdj1kB3zX8xk3Q3mBHWrCplWen8Qc4PPzh4vDAGRgdJYTQkByCc
	 SHNe/iRi0sdv237CL94MYb3dSuCx6uNtRltlZnj0QIEtjUfbeq2eGLb0brhG9ifRK4AuQ
	 Vvr8KbfAazM9sqjZrxLTma9HA98TfhPXyDZEyMUiPiGBSBIi4rb/9tIZZrNsLRrNyUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373491;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=isbr1OjddVk+3JtaU7PRXe4+NgDk22puK1fRt5+yxrE=;
	b=pMftw+2q92eKuytoqNAy1Rkzg/HjcE11ORBSIiK2OvTmPJm2Qm6PkcM+9mX1Rf5v+18d
	 bpnbx0FeUU6xim9kCU4NenwgFkB0fMgLPReiles+jqfgMcOxdOt021XjyKtMWLtiiV9zC
	 pxIaefaV9dXKXCiOcK7SwIj2PRfDz+aDBUyG6EQmTrZt4Hhs4i2cKVQ4Vbr8bvLkccvPD
	 ORIh1+/ReXcRVIkBY6Df+yngIHSBuiqnGAfjCOvcsjqYgT3TnNIb3ee6+iK3aqv1ZMa9n
	 KeWAXBY413knW6f1qA24t8EDeOMd9it6edmVMOvOhCTUkLfcSxyBirGwqiBlz2tLWKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=aoiC8pmG;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=EgP9Mnmy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CF0606A31D;
	Tue, 15 Dec 2026 22:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06CF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=aoiC8pmG;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=EgP9Mnmy
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGOuD2817845;
	Tue, 15 Dec 2026 17:24:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=isbr1OjddVk+3JtaU7PRXe4+NgDk22puK1fRt5+yxrE=; b=aoiC8pm
	GGLN27eORfg4XA8CskC4pl70rhXRC38ca4dS3G0HSaZv0iKarm7IfzS9K32Ysta6
	VUMtOuxBqKq0kXBwLOseEJY8PbJ9jL+MzlSZjC2hlzTyGd8nFIRaJedADL6Wei1v
	SfOhjxUC2VaZXOiYF+fNlR6V86KATme88N0jh2i/OHmVc6JhUkUXgiX7DlVsSyfi
	Rt/sKgFal066xW/e/6cTaOGpUr6ymxJyGOS6Ccv8oIML4XuuZaWa7kXyYo5bISnz
	6KoWYyubolQ7EEcxHMNnMEAYrqaUNC9T180iM1qG57eujIIfG72fDqMR+n4XgaIi
	HAsEiKwAZ/sQefw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=isbr1
	OjddVk+3JtaU7PRXe4+NgDk22puK1fRt5+yxrE=; b=EgP9MnmyCcT5t02sPG5QT
	lcgEqwhccLI266akC0aWAZESbs4AIMCg9BgIJasFBaO2tNR0Oiz3Owm6aYNb1WJV
	YC8rVtfvqic6C/XerMWSHTFHqxQ9DIK/EGdU5jgSCFBr/0zANYIXeMOTJmzorw5z
	wHt1yRV7QKpE58e6RHlNRuwI5NYkjX6GAYfCHmwGv9x8BzDDFlUbQ4BrE5V1xMnB
	HyZax0CkmFW8uIDQohySNh99eHGvlSDuvZeTzcFxXYOXDUqK0svCLI6k4AKIFQ1U
	paGQPtZYZBkdlcY69W6SxrU/j3BNMEvq0XMHV4MCuwrYPl1jDGFR5ZYidD8nF8Mf
	Q==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010025.outbound.protection.outlook.com [52.101.85.25])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jk1pfkent-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 17:24:20 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OlYK7s/rofNHnuIOdxh+YMn8HYrbapPXqBAvLyhQUHjkuLKfwi3IjbWj4TIvLk6k5VVueOAUnyODyv9cRaj2Auj0JrAEVb15O1sfFVQd8kDhyP5WSXUMGXQox2ootzSU4f7z7EaI2/gug5n2ofOAaSEkA6G1+W3Ul6JVBV349MVHUNg9J2XYusJvW1lO0FPvsociTjYwLiD7TimFVsBCO9NJGe+1eaLPfwS3Pm4eGQbNksE00pWZXBwRLdTwFET36shOV4GhttCJSEtn1lurkjD5swvIvN2jH7wifGSh8lfAVgTh0lN5kp8jyWDHYFTPNloe1U789Adcwh2UTnmINw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=isbr1OjddVk+3JtaU7PRXe4+NgDk22puK1fRt5+yxrE=;
 b=WaGkAa/4BjxYPg1XrzQMIdglF/ImsPm9Ue0oUUL7aq8vNQp/o79rmbJxGPXNofzcdFlnpaX8u1yBioP2aAEuLwKqfknJWN4uwx7cokHEgboXHWl+/DSDGpG+ebSOOEHalQHmdQBEosq1xSoYDQYtd5/xiEw+p55c7dJ9aE3pEPU1OhJ9i/0u8cdAeIMZuTb8eC9xatyEZuclR92REPnLkiRRjbhUa5ssJHkukNhpm3B/sV1259ycDIYB0qoVs4rBscHYSYMXsTL65NMgFGTmr+6VzU4y5CmoGaGGjsTo6nRTG1hiO7MrW0bJJP7/lsPmhe9bHk/229nwr8KyZkeVmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by DM6PR03MB5241.namprd03.prod.outlook.com (2603:10b6:5:24c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 22:24:17 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 22:24:17 +0000
Date: Tue, 15 Dec 2026 23:24:14 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Frank.Li@oss.nxp.com
Cc: Matt Porter <mporter@kernel.crashing.org>,
        Alexandre Bounine <alex.bou9@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Michal Simek <michal.simek@amd.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Orson Zhai <orsonzhai@gmail.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        Chunyan Zhang <zhang.lyra@gmail.com>, linux-kernel@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sound@vger.kernel.org,
        imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH v2 0/3] dmaengine: generalize dmaengine_prep_rio_sg() as
 dmaengine_prep_slave_sg_context()
Message-ID: <ayG9-7KNBglvxY4d@analog.com>
References: <20261215-rio_sg-v2-0-2cc66784028b@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-rio_sg-v2-0-2cc66784028b@nxp.com>
X-ClientProxiedBy: AS4PR10CA0008.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dc::10) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|DM6PR03MB5241:EE_
X-MS-Office365-Filtering-Correlation-Id: e96305b6-5713-4bbf-e55d-08df5afa2863
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|7416014|366016|56012099006|11063799006|22082099003|18002099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	uIzDtw7Isb7Ws/1lBrxExxM5eUeYa7xfZ0SEjOHCyqbIyIl3VWtY58vsmqVOq53Whl26gjb0eBiExkM58ODUrIEzzyxZ83rXrttQLqxBdZrJVvhrq1xA3ywwZNcFaAD5MOdrqywZwmO0BhRmNWiMdgLfURzIjde87ZP5DTM0NBEG0PkGk+KscovWqaVI8xxp64NWCAgXn5Es+T3L7Bl+Z2WnwVi93O4dgVVJT9fIWcG5o2QdBCgU3DYhbvZaTK2guxv2VLECnOOuPYXpj50NAzgYMD+O3mOFyrN6RJw5nsBsgku/Zo/Z0cjypGhUIyDctyqvcOvSJV0B6BqszEnDFIpsdyCJn9cwjkTynb4fOIQ0H0gG8s99JRIrRhceqTt3GMCm7ucN5G5s/nZ9j1FmhgTpzLWxIq2V9xWVYNvGii+E1yEa03P1utMDJLRxJW7CiIDf8WGCDcNuKOrewy8w/huwWdOn8CBSAlJz0FWkeJxM5wzP7ObFlpOzCNReNDN0TJuSPuW6RJsaXy8IXJ7eAQCFNqjrZxzW2Ei1IdxC3a3H8Jnoa7dvX1yLUNKH2DHp+CAvGdqN1UwY0nJsNKpR24242xDoohUifov+AHZdmd9uFGfWY7VzcODWTvfvcB/bzNavH3xmAqAkhZZi3CL4spz7XUga2EwO9YLWtezY1wk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(7416014)(366016)(56012099006)(11063799006)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UVhsY2lIaDJSY3lKcFlVWmZrTlZMYjE5TmxkUzl5S2g1QlRDSy9RMVFZc2Zi?=
 =?utf-8?B?ODE0alQyaEU3VFZqa2NsTE9YQXhVNG8wVGQxRkhYYUQxS1dMYk1ZU3pwLzZP?=
 =?utf-8?B?NjdyYzlETDdFMVh6SDFBb1N5cVJqVWNXWThhTTVyUng3R25aSUlNeFF3Ymtz?=
 =?utf-8?B?T2ZlYTEvNlR5UkczdWNvTnRpVXFuNHlNZzM2NFpyRXZrZnRnUG03d2xFSEly?=
 =?utf-8?B?RDh2dEllNU1GU1BPRmMwSTBLVUpaQ2tZSDFuYkRjN2JOaGZvRG5WcyswRnZy?=
 =?utf-8?B?WFM1eDluVlRCeUhJT201VTJONU90L3VGckVoRjhKSmhQZlVaT3E3YU1LVFVT?=
 =?utf-8?B?TVFqekp4d3d0cm55T1JvQ0graytEQWRLMHVmbmFVSUIrYllObGl4ZTF5VHJR?=
 =?utf-8?B?YjF5TWhMTW9kZ1NvMU9GcWVhSkFOSUVBUE5PeXo3ZFVHbjFmRnFmaXMzd0Z6?=
 =?utf-8?B?Ym1JTWpWZm1IclBiT0R0NnlaMk0va0lpWkYxZHJ1dzNXVkJqRXNOTnN1Nms0?=
 =?utf-8?B?V1hheEJGWGhkMnRtUmV2ZklwbVpZNWpCSTBPV0xTbmluYU1FYjA1SmVqVmJ4?=
 =?utf-8?B?aUZ6NXNYZEd1SVZ5S05vYlE1TThXc3JyYktNQjAzK3dhbmFaOWxMaytRVUQz?=
 =?utf-8?B?UnpVckJXZksyWEc5VVd0WllSWkk4d1d3Z2ZlbmpwOFdrRUdvNjBaaTV6QVYz?=
 =?utf-8?B?TXMvSW9RcU1KK1ZTNDdZZ1RhR1pPaG5GQ1ZUWjFiQzFQYmlRUUlHcnVTYU9Y?=
 =?utf-8?B?NEVjQmR2NnRMdExiYTdHUkFXeTNVS1ZieXdxYW5SbTB2UFB2R3FSTlMyYnhY?=
 =?utf-8?B?aS9JUVJvUFBIL2IwMEhZd3RrMHhKRUJyUHFyN0RvM0gzME43MkExQzNuSlkz?=
 =?utf-8?B?c0Jnc2xLSlhaV0V4MGcrRHdPTVFmTS81ck00NVI5aGNBTFZ3bWNjM0dQTFJR?=
 =?utf-8?B?azM3K0djNW1hVU8rR0JiR25IVjhOMktqdWNFUTQzUEFTOVVwRGc2MzVQbWtQ?=
 =?utf-8?B?TFUxT2l4S0k4aHpjOVBhTjU0TjVETCtDZFZsL0tHMkU4bm5EZFRTVWwzaHNa?=
 =?utf-8?B?VWovTWl2RjZSdG9kbTA0RHByRWRkYmt4WEJqOXFoVEhBeE9nUUcrQmFBNThE?=
 =?utf-8?B?NlNxR3FXbTF1TlVnbjdOTlUrTGlVbjZjVjhPb2hGYkp1YytEcWRBUUJqZEVw?=
 =?utf-8?B?NnZyaGxzWUpNTy8xVzRZUGl6RnN4TlZhSDVUWGxwdVZub3ZzREpBQk9QUzhU?=
 =?utf-8?B?ZXMzeU0vSHBYbFQ5UmxseEViMlh6NkVtVHRkK2FUVis3azVIT2dGQUtrSG96?=
 =?utf-8?B?blpUajZwOEtRamN4WXROZkhNN29LVnpCSmIzbS9pOHZMMngvcy9CSU1SeUkr?=
 =?utf-8?B?YUZzN3dJTmRQL2VPSGN4eTlhWEFtaGM5L0QyOVNyK1FKTXhuVXhrcCtXRXp4?=
 =?utf-8?B?cytBL2lQQytiNlJibnpXbzZCcFQzb2VRZ3RYL1ZEbWZOM0ZManFsMEVsZ3lM?=
 =?utf-8?B?YjM4TkNINjViTTlpcHJzNTF6R1U2QTdHSDVGRmtsYnhqTmlWcnl2TU1qRkdl?=
 =?utf-8?B?QWVGSG95bEVhdVhXMzRXRW9GR1ZjVUV5RHNsV3ZaWGZpeGlsc1FUNDJzMHIv?=
 =?utf-8?B?MVpibjh1ZEFodVRJYkFjU3pvV1FiY1ZzWFV0TEhiNzBHdjlRME92U0Jqb0du?=
 =?utf-8?B?SHFpUU5oWmkwNk9Fb0U5eU43RCtNMXMvMklWVFBDU21YSzYwUGUwdVFNdkla?=
 =?utf-8?B?RGo2MUpiSXAyMWJCbmpnRXZqVXkrQlJHREJubmtJUXEzVWNNOUplWjZXU0hN?=
 =?utf-8?B?S015c3B4aWkwK1pGWTN0U2VWdWRaYVlLYmFnOUVKUzM3L1crYWlwWnVMYThS?=
 =?utf-8?B?algyVFIyUmlYUmhGTldRemM5Zktydk9KL2ErYW9XY0FVcEdpR1E1MW5IY2hj?=
 =?utf-8?B?OGVFUUhuMmd4cFprZzAzY1BPV1Z4WTdWdWlRNlM3RXpoM1F1cDAzVXpLelV3?=
 =?utf-8?B?WEliVERmbnpvblc5c3hXVzN5WnlVOHBnR0FNU1Q1K2o1ckU1UW9mVWxKVzMv?=
 =?utf-8?B?bnlqYkJ1Y3pGRG5wbW9rNkY3Zk0zTW5VeHgrYnNVWDEzQ2lvdFZEKzBraEdH?=
 =?utf-8?B?SkJma01ocWIwb1NSaGVCZXJYa09xSlQ1d1c3RGVZNElNSStFZjQ4N2pXTzZU?=
 =?utf-8?B?REVTeHVrNVpyL2ZYb1N3bGxKekdEcjNzQnN0Rjh6SjRoZ1g2L2xpRGw1TFF2?=
 =?utf-8?B?QmVlSjhvejNmaG8rc3YyOGhmN3U0TFZQQVpoQkNZQm1IbWRTZ2daajUwTG4y?=
 =?utf-8?B?SDlxWmJPUGtFUnBXSDNSUXRhbTBYTEpsNWE1OWdPaVF5ZVNxci9rdz09?=
X-Exchange-RoutingPolicyChecked:
	oo8pvpXDXPQ8+m6LpyDSIRyK/No0H4ZPBIF+La21qaeFqTlA3XO2DGbxRu6ZUBUFlQcnxfn9MUfS8q6S2Ek+N3m3HLbYbRv4ZNwkTVomfcXKS/N2Tc8cNRiKiHVsaGowBcSe1eP1jOE48htEB8HGOhTqIXVRJgtVi7EaD+tLbH0RqR0jOkpm88syQIs62C/hmi8JF+Qhh5pvbC61Rfmq5Ud5ojWPlOQq7J3FG33IuwHoitsHHzLsM8zFfRCYplEtQC2sB6fEK3+AX2Ul637opX7Xv9zWbspuBsl+IuGE1sSSJG6cn8zSl8LbKpodhpcPN8PRwE+1mLBym8aKRYW/2g==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e96305b6-5713-4bbf-e55d-08df5afa2863
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 22:24:17.7990
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZYhgLonigia9TWSGZ/5Ac8fvJaJDfAk1/dDFveyFOncAz24L4E4NT7ii0lvzvp9A0Yr0M9JRhuNOXvIkz/96WdUUhE3XF4cPXcdp4W+Mg5M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR03MB5241
X-Proofpoint-GUID: cvhNh6AnlXGBN2gCjF3YxCg37yL44vp9
X-Authority-Analysis: v=2.4 cv=F7fC5ahN c=1 sm=1 tr=0 ts=6b21be14 cx=c_pps
 a=vKxAdbwNlT/VBnJ0vobx9w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=N--XFCr6TIEc_64PeIT2:22
 a=8AirrxEcAAAA:8 a=gAnH3GRIAAAA:8 a=eCgB51Q3NrxOHcqX9XwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-ORIG-GUID: cvhNh6AnlXGBN2gCjF3YxCg37yL44vp9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4OSBTYWx0ZWRfX8LgWqSldhXEM
 D3+nVAVN+YQgR3hwZXGMzcsAM/2K0Z5eXj7r1/tON48ilLFLwjcJjaVlQrIQlie4caDIA7QqjFj
 hQg1jpLsZW6CRVn8iA99RUMilbEEM+6w5erfW3k7be1Y7zhPt3eNAmyjDc10PPZrbWZGiM4gyCr
 a+i4D98xs4M9wnqdTHD1jAngb60HnVnbK7o5kYvDMm1RNNwZHEtj8zgSD3Uth1FDlf+wyITQKbN
 sEOlv2m/sz5S+w/vhU9GzsQ+00VbXvWfT7/XAwurqi7JhY4WKLpI9557/y3xgw/EIDSYfUe7o4d
 QM/aGTqYxEuQMLMFOSIc4nApRRpcvpMThP6nG1oIoDXZCnhZlqswtU1jk31vpdT9WhrP8/M0DLz
 2U7taX3CCdondX/VI7XigjHfSTAFH2eLBHwYudLqhUSeh+eKXmC+u73m13GbQtc8apf1ziYfqnv
 wn9p0zJ5H2Qm+OGEbEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4OSBTYWx0ZWRfX066SV7z8llk8
 jVRfgC1b2c6FgKa+AKTTnxu7C3f7Z3jZh7XPi8iRx5mqqL9qFBndq9N0QxSaHpx5Be+ZXACCbWk
 IAEeyRKhGwthGr6vJiFfEh7SzS4Wk5IGL8fQcLnKW9TsWppAg5D6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0
 lowpriorityscore=0 clxscore=1011 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150089

On Tue, Dec 15, 2026 at 09:35:48AM -0500, Frank.Li@oss.nxp.com wrote:
> The dmaengine_prep_rio_sg() helper was only available under
> CONFIG_RAPIDIO_DMA_ENGINE and used a RapidIO-specific context pointer
> type. Several drivers need to pass an opaque context to
> device_prep_slave_sg() without depending on RapidIO.
> 
> This series renames dmaengine_prep_rio_sg() to
> dmaengine_prep_slave_sg_context(), changes the context parameter from
> 'struct rio_dma_ext *' to 'void *', and removes the
> CONFIG_RAPIDIO_DMA_ENGINE guard so the helper is unconditionally
> available.
> 
> Existing callers (RapidIO and Xilinx AXI Ethernet) and the Spreadtrum
> PCM DMA driver are updated to use the new API.
> 
> No functional change. Prepare to make struct dma_device private to the DMA
> engine.
> 
> Because only 3 user, which use context when prep slave_sg. Suggest direct
> go through DMA engine tree.
> 
> Signed-off-by: Frank Li <Frank.Li@nxp.com>

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>
