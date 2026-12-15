Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797373470;
	b=2/OTw0gduxC2LckkB2myoA7tQoTPEeUIi1j7F6nxiqkLgPzdHDwT52luWuIixOAHPmq6
	 iOrMXcjXYzwLPedUaFORUL3XJHvrjJyvRftqSUJqa/xCE7SIgRMBrVElDYabArpe9ewE9
	 xTtSGpymHE74jh+SNdT7AJ7vhddX3hhYTB0So3x23KdwBC1ErW7lVGkkxMPxzqhWPHmGM
	 lYZbuaa7FJWd9TX7oIHtTDO6s3zpb+vvtRrSLDR/g8OQCk/FSGV4zIgFoa7+y9JzIqDwx
	 CI1Yd1GoiY4awCqMlXIWg+ppTB3YlEhuw4Y3ktAhaZhb9GJyz6A7Rsj4oQuws82+yWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373470;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dqtQDt+W8uns4ZB1ViUnFJTqctlc3LNrMO1SHn80xwQ=;
	b=iCQMvxPagr27Y8L30WGaZhXlAHpn11rET978o+6JVZ8CthQKIxUjmK2QkA3947yJaziy
	 zvCeIhNAhwhKSJ8s/h8Id7HsyvI6y5QK3TedsFXw/sFQOZQv13VZ8WqD6A06gw/hFRSc0
	 IuY5OLfUWjolJ+aOK0dAmjW0IJ9562QU1ktgOtG6iJZiRB8f67I1B2UM8pn/TUmhX8CUL
	 GhT5iIf4y9TIXFRaDjBrnoXzxD0/X6fZAY+6ZZMYbzIfAnos2RnvFixz9WBIJm1dI/3yX
	 d3YdyAY3BVW7yUGRjGEvINPeRFiO79K50lYPtZd4kbmsb63cBC+/q4PZrQvOKl+hfLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Vwjap0O7;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=DVDdo8zE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C350606A31D;
	Tue, 15 Dec 2026 22:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C350606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=Vwjap0O7;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=DVDdo8zE
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLFbiR340108;
	Tue, 15 Dec 2026 17:23:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=DKIM; bh=dqtQDt+W8uns4ZB1ViUnFJTqctlc3
	LNrMO1SHn80xwQ=; b=Vwjap0O7rfc49OdbZ+SayUS9otS1Ae+QkyG9KM4gUDQ5+
	ixrdwvLTKi77m5EhbpbKBy07zTPKicKJntuheDLGdSA9VOuHkufubp/b9x2AR3sF
	yVsX4YsCAF23xope6pALfiiDdgB+OjqFXZln+EYtoukroDF6yFB6upSrDWDLfpr2
	yqVTfFUVDL+pzo820HKmH2fauRWVESKgaVsNa9YGZ1n7bzaM2DCthGugIdReC2QS
	GHxsoQjRdgPwFqJ+2MxWoCHsDN9d6Wgs5zneoxg4Af+C8h9lf9t0/lrlbY0bKpYJ
	9tqBv+vsFkmkeWbZzSjM0QlqJ4JC5GPCoVxkmcpxw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=DKIM; bh=dqtQDt+W8uns4ZB1ViUnFJTqctlc3
	LNrMO1SHn80xwQ=; b=DVDdo8zEYYRs7CS+NFcoy0jbzB9B2eyWU4sM+kNFR08R0
	6Nym62aXe2P7EMce4eiWiQzW5jbtYOECPZ2k+wI3hjkRZBosZdul5ygVQMBgJFbs
	zeI57LZvM643jZGO72GCMIQct1DmZs8R0LYn3uqUrfuVzrkzaEZD6q8GP6G3yGTd
	tWkUEaWG7yoGvFvnJ7Em///lUImtaaP4UzCnrH3H9bQ++vVfV6wf2k25fboolNlt
	rHZPBUwa/rqPSMZiJJqO8z8Zf/MIZp4aujRYaybBY4TlaIw0d9fLtQOTW2d0l3ki
	XACBJi+gRR2stok5zxXMTsFc+hG5LRT6Y8VLOJjlA==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010046.outbound.protection.outlook.com [52.101.61.46])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jjnq8dxpr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 17:23:55 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O/g5mT7F915PKB1jrGWf7SxEB5zuy15/8t8Pb1tkxa2Dw/2oEvBxbgpfwhB5nzIXzlO0MoDTddxA9kMgPli0lwdiNA+Ul/v8GOiO545EiAWZebZmlBQyUOyEtKw+Izm2b8rjjwI8E6cxyYoIsjlJWzh6NILN3CvvGCUpJYgtXLFBPLezuKehIkmvXgvum/gHlFQ2X4dxFZ6A0gFE8xZ7i8xZg4QpiXozRf432X5XnOqKMmAMkXB/uM3Ev0ltdyoHiuB3ni1s8ydyC8554MhYay2rdTDmbSOQAoYSMOKLJGJVAmChxjSZbjSuKWlKv4E9KVGwI7rM40OfQOpEz/eiSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dqtQDt+W8uns4ZB1ViUnFJTqctlc3LNrMO1SHn80xwQ=;
 b=HrkUsi+HAjroDKLb657C8N29Im+ERa2gHzwu6GcEgACZQBvnaLZIxhva3vX27p/oCU6v+A4WjjtNhgNBrXB7scgI/A3yBL8VEQ+M/e/Nots3h2PZfjGPOG+ZP9YZNyCGvxJawpKoxlgMbb77Er/nkGXLHc68MWpKJVVisNEnOEN38JaOlCMj7lgal/BybdU9sekv5ZJ8vGxreDZJh35Ol9SjJ4RBXwIAS0YNLTjF5ultcy0izE4K5oLWQJKqQE3sAVRS7o4aVf9qsLp72lkFGIfIjM5ZchohV4eluLCiKXdHJbZr5b4HwVEnKfrw6Z8A/Ui0OiwQl7GvgH9Q9Bi96Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by DM6PR03MB5241.namprd03.prod.outlook.com (2603:10b6:5:24c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 22:23:52 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 22:23:52 +0000
Date: Tue, 15 Dec 2026 23:23:48 +0100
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
Subject: Re: [PATCH v2 2/3] net: xilinx: axienet: use
 dmaengine_prep_slave_sg_context()
Message-ID: <ayG9sidrG9gWLkoJ@analog.com>
References: <20261215-rio_sg-v2-0-2cc66784028b@nxp.com>
 <20261215-rio_sg-v2-2-2cc66784028b@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-rio_sg-v2-2-2cc66784028b@nxp.com>
X-ClientProxiedBy: AS4P190CA0021.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d0::6) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 0f2bff90-be7b-43d4-a0f4-08df5afa1900
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|7416014|366016|56012099006|11063799006|4143699003|5023799004|22082099003|18002099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YwMKgRgwRGd8bE6pbm+KECoqnMOzOQGWrrqi91W7jWqpf5dXiw0VjWab4vtoucpsWN7HiFNs/v14Jq/Mc5/RKkVv5WQe63ykySGQjOJDj3C3ELLbKJxExtWPHBehH3m6ceV3UW/DTBlYoGZiZUgbMkoVojiRbpeoQlMNqy3b89D1yftgpFIF0JylZLtkucYUYQ6HiBgtyGwXGonSQjT8wKj95WLqB4x20Itf3/uSeqBtd8CVJjttRF2zAH0Eepeee13kY4edPQKKHjF9ojsBJRyrzbwhqGPjKxyaNtI51a/Ccr1w/XPUlOmfxEDluwxDm8y3CRifGA28liCOzhrzuE7nmctvs6AJODfIO7sNUh5M+dxIBLugQbptMpbip1bcN2b7g5rJr4WWngRTQBoK+cvPcRAiHpg6AWhR/Hfg4ONNjA6uUi2HrSWSewGnpRUuIrC7lP/FyoBE8Xpw+7XUV4Uxp72omYSYQfB4jv57WfLP8gRduRhv2aeMeX9Ytv+gVGTTFou5CNxcyuvSn9NbJ70Q6FY+/LDgg3fFlwOOxnn7Vl1eEoBZjwCzNOXa8SYIL/AKOHuJQlKWQ81ruQRJlJbAGGkj9O4p836hjpv7K3DacpXIkQEy+2A0m6YV+xcPYHFqRypTVvlj3p/KDjeT1P/ehVCW/ktF4jA+kQW4Lno=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(7416014)(366016)(56012099006)(11063799006)(4143699003)(5023799004)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MldzY1Q4N2NFS2VLNG9KUjdGRXJzc0pnYmU0WTBELzJxSjRVSG0yV3gxa1Y5?=
 =?utf-8?B?ZFk1Zk1HNTlrOFFoUFF5OGtybDlNRmNlY0llU1plTW5lWDl6RVJvbFk0UmF6?=
 =?utf-8?B?ZktWS0VWb0VscmxIUlVGbzNWYVluc0F4aDl6akdoZ2ZZbWhQMXJoRnppK3Iv?=
 =?utf-8?B?dDFucnR2aktETWEvMnZDdXRIemk1WFFiK2krcCs1eDZ1MVFiWkZpNHpUZ2Rr?=
 =?utf-8?B?ZlhtakNsVEdIdEVma3UwT1FFVytvUStKV0VHRU91MFljYmZKWmhYNXBuRjVz?=
 =?utf-8?B?RnVKamlUMnZRcE5VK1UydEdManN0dkZITDB5V3dkbm5uMnlLRTduSUtxaldU?=
 =?utf-8?B?MTJKTzZ6T3BEVml1N0p1YUVxZFEyaDljVjJZU3JucFlFL2dWd3dCOXFYdTFk?=
 =?utf-8?B?Sm1JeHp3MmE0c3ZiVjY5d2JMQnpDYm51NVZqOE00Qk4vdzkzeGg4dFZXaGhJ?=
 =?utf-8?B?b1JTUUw2eTc2Zk5aVjZDaEpTc2tobm1uanNWbXBKV2s5VGh3TVlyS1ptdmJo?=
 =?utf-8?B?Q2RqMnpiZUFXSEdvVlcwY0JvYVc4TlpyUnpkVmxFTFZmTGlRTnp2Nmd6UTlo?=
 =?utf-8?B?N2Q4ZGhEVVJZbXZoUkROVnlwWmJBTHdDSGJ5N21yV3RQaFpLeHloaUJGem9K?=
 =?utf-8?B?ZFJVVzgxRkptMkRTZWwxbFNGaXgwbTR0bTNRTUlDdGlNMDcwdTQ4SnR6THJo?=
 =?utf-8?B?NjIweVRiazVKc3Q3aHJnMC9lWlFkTEN3SFJzTnFFOVAycE9GcklXMVJUcVF4?=
 =?utf-8?B?RFpUQ3FaVlRYQXYxekRTZ3VKaTJVSzNnZEVDV1pOMFRYaWRkcXFmcmtHTk5N?=
 =?utf-8?B?OU0xc2wrWUxIenlMUkJ4YzB6dFpHZ1duMTVlYmhrdmtvWnB5dWF1Vk44ckFT?=
 =?utf-8?B?TklHQlhCckFHZnR4Y001SFNkaVlDUHVQdXlzNHB5Q0FPUVRPSFBLSkg5U3FM?=
 =?utf-8?B?Si9tbjV2Vnd1OEEyNHAzeHlqaThxZ2t2a2g3bGk4SS81SnRnK1R2ZkFaM21O?=
 =?utf-8?B?VUwwVHB4Z05RQ2U5Z3dOUitPK2RGMkFXaGRXQVRJa3kzcjBWK25pa1ZyZWtO?=
 =?utf-8?B?dkI1dFRJdzFqS2pMZzZxMVVIZkwwVmtRejdyQjZJbVVaQnJLY2tsdTloQjdS?=
 =?utf-8?B?aW0zcFA4L21SNncxV1VYTWFXVFM3MFI4MUc4dXMwVGhMbmJTREdMRGJyS05h?=
 =?utf-8?B?QUhBZ29semZhTWJ5SnlLODZGaEwzak90NVQxZnE3OGdhc081bU44VmNTK2pE?=
 =?utf-8?B?QVk4NUJ0aURKVm41ajVjV3Q0eVoxSHhuZkZYaFR2VVpERHdPNkhzRnFHajhF?=
 =?utf-8?B?TG1uN3VJWDY0dEtGM1R4V0xyQ2NORzI5USt2ajhNclBHSW5odWpTelI0bkRi?=
 =?utf-8?B?ZWJobUxxWG0ydHRVTXpMTWNnWnF3OUk1Sk9ZTmlBSk0wRXZIVFlIY2p0NXZw?=
 =?utf-8?B?eXZKQUx2WDFpczBIMXQ3Ty9BeVpOeDlPZGY0bWlZUExQdzY4S24wVS9pcmFB?=
 =?utf-8?B?S2ZSQzF4KzhQL2JhMU5ndCt3NVowVTdRM1pXS0ZCd1Z2czZwL3Rtb1NLdk4v?=
 =?utf-8?B?TnhBOTRsLzgwSVpLNVpBTjVEdE1wK1NoSzB2U2gxdHdKYUpDdXlxZ3krQTlO?=
 =?utf-8?B?cDhUU2Jsa0haQnRVd3JnTDNMcDFDN2lkRUxiOThXZHZLWUZWc2xBVnpTQ0Ez?=
 =?utf-8?B?QVgyMlJadmRwVXU2eGx6QnlvVWFSMnRlRzhlZ0c4MEo5YmxKK1dWZGtxRzR0?=
 =?utf-8?B?N0pSTDVzWjRJNXNnRG9uQ01hWjZMYlFmVURhMXZ2S1NCR25lWW1pZitlTkFa?=
 =?utf-8?B?SGVTY2xrSFJJb3FUR2xrVlNaVTZLY2I0b0RFQmk5bUkrWEt0dVV1ZCtHZTBP?=
 =?utf-8?B?b1dieENLc1FDcEl5dlhiTTdvN29uVWxHL0h5WGdYU1lxTWE4RmJhOTB3UE5i?=
 =?utf-8?B?R2w4d3lyRWhaQ0ZnaG9pSGZJYUNIZlNzRFZSZVFPQzZnbGpjbVdadkhlbnFK?=
 =?utf-8?B?TUZ4eXg3L3V5S1J3a3hrZittalJtUUl2eGZCc1NqYmFFbUI2VVZ5dmppeW8z?=
 =?utf-8?B?clhUbzVXeVVWc2FGdUNEUzRucTgxMHRHU1lZWGg3TUE2NUVGcU5HWnp3NEpz?=
 =?utf-8?B?M25BVUdLSHIvRjRMVUxRaHFraTNZU2Y5bVBmRGNyUG5DZkY4anArZEx1NGVL?=
 =?utf-8?B?V1R4eVRPUEFRWDdocHZlZ25FekFQT3BZa3FpN1VnNUQ1bnlYblNFay9UL3pL?=
 =?utf-8?B?L1NuWkptQ2xITEN1Q3pRZDhXTFdjMlM4U3pzcmdGakJYcUs0aGRoa0NaN3ZG?=
 =?utf-8?B?VXRpNDhxT3pkV1R3eGxSU1N5UzlkRGRFejJiQk5QUUxsbE44R0pUUT09?=
X-Exchange-RoutingPolicyChecked:
	hNeKLPCLNQLg3c8m6FQIso5+DuIX4/D+ROpzMrJnag1JGDJAl8f2EA9blW6qJUHnJob3cCN+VNpFTQwF+VUQSzcjPhlHSxxAdB4HfaT3IBbGO35hq14V2v2cjtAjrBmO1FwO0htVVnqEvavVIk8jib+Bs5pJqqqUpTTmxGWg7f3MZNls4CbYTAI8LBtCui8IQNcsxGkuI+0Yt7D2FdTH2+rzm9bd268i0V7HrWpyp+WEwo0nzqyugwY3TggWR7kxFisy21e/TYeWZS75KPzGvme4ovpOBo4RkYzzkHkSHtvHcNnjww5erILkH8eaDp6IdsCQNRR64r9GpECkZFdxVA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f2bff90-be7b-43d4-a0f4-08df5afa1900
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 22:23:52.2680
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kFwF3Efy1Kn0vuOATgbzQG8/T1CGQmFsGacnRH+KB65gZyDPMNLJs4RVu6QQyWeRZxeWWnmy5KckcsYwjoVy+7wtcbdVvNvShbNRC0C0des=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR03MB5241
X-Proofpoint-ORIG-GUID: HTjVaIArHepphIPaoFxHFTT26DLJX1cW
X-Authority-Analysis: v=2.4 cv=fak4WEQF c=1 sm=1 tr=0 ts=6b21bdfb cx=c_pps
 a=JoWddxUZA+6WKbGFiApbuw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=8AirrxEcAAAA:8 a=eyIN83Zrm2TEg5UfSp8A:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4OSBTYWx0ZWRfXxFebdpzE98YP
 yaCHdc1y78h9c72dn7Uq/ZAHDCG40yX4jVIpdpyyP2+M2Gbxul4qyIoFNEDouWxdw7dMNZYoqKa
 wXlkDppGA4wAN+f8thi25RshkfVR3XVRo7YnE4FGJ1UdGqtULI2u2UUTvNFykUBUqT2ZEvUtWgd
 7BFiGhHj9GgrJFrMYPeMVAvm83iVB2SpsA0QdsrZo0HKJUp6lQHyn4vtGGD/6dIj/6xTSf/LMb6
 fTwJD/0eCHFOltKQS5D6pEoABHoN3dlcMMhQZZqgisMS5ovmWccRswUT7OodUMeO3bNHXd2jhBz
 fDt3EpVIcw7I9HUDEp/ZK/y5Q0Bgw4e0c56kBUdkOfOEbKaX+SC9HGPoRm9Q6DoDKBLqugKZ9dm
 oSHuQq/jCq90nNtrsVMP4NtAanA3UAXAJMSOnPnkW5KC/R4A9uvA/F38U7EfVgWtkEi0gQIICIj
 Tc1mFVqK0F+WgwaJAWg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4OSBTYWx0ZWRfX+u0aP2sGgd4R
 JtUlBnbv8QvXcWAM08VNTXh4gPwE4CpytWUvwYYmPNoDeHHmcEsT9hfqdqu1r9/iLFYzNyTrisI
 GjQPHNt0/8kOtmk9PDnxc37a1u4JSt+Xw0OQVmbZF0kHqs2VN5Xx
X-Proofpoint-GUID: HTjVaIArHepphIPaoFxHFTT26DLJX1cW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150089

On Tue, Dec 15, 2026 at 09:35:50AM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
> 
> Replace the direct call to dma_dev->device_prep_slave_sg() with the
> dmaengine_prep_slave_sg_context() helper, which handles NULL checks and
> passes the context pointer cleanly.

[...]

> -	dma_tx_desc = dma_dev->device_prep_slave_sg(lp->tx_chan, skbuf_dma->sgl,
> -			sg_len, DMA_MEM_TO_DEV,
> -			DMA_PREP_INTERRUPT, (void *)app_metadata);
> +	dma_tx_desc = dmaengine_prep_slave_sg_context(lp->tx_chan, skbuf_dma->sgl,
> +						      sg_len, DMA_MEM_TO_DEV,
> +						      DMA_PREP_INTERRUPT,
> +						      (void *)app_metadata);

I guess you could also drop the unnecessary (void *) cast, but no big deal.

>  	if (!dma_tx_desc)
>  		goto xmit_error_unmap_sg;
