"
Test double modeling UML Association and AssociationClass link topology with memberEnds, composite ownedEnds, navigableOwnedEnds, and disjoint composite ownedAttributes.
"
Class {
	#name : 'OPUMLTestAssociation',
	#superclass : 'OPUMLTestCompositeElement',
	#instVars : [
		'memberEnds',
		'ownedEnds',
		'navigableOwnedEnds',
		'ownedAttributes'
	],
	#category : 'OpenPonk-UML-Meta-Tests-Models',
	#package : 'OpenPonk-UML-Meta-Tests',
	#tag : 'Models'
}

{ #category : 'accessing' }
OPUMLTestAssociation >> memberEnds [

	^ memberEnds ifNil: [
			  memberEnds := (OPUMLToManyLinks on: self opposite: #association:)
				                slotSelector: #memberEnds;
				                yourself ]
]

{ #category : 'accessing' }
OPUMLTestAssociation >> memberEnds: aCollection [

	self memberEnds replaceAllWith: aCollection
]

{ #category : 'accessing' }
OPUMLTestAssociation >> navigableOwnedEnds [

	^ navigableOwnedEnds ifNil: [
			  navigableOwnedEnds := (OPUMLToManyLinks on: self)
				                        slotSelector: #navigableOwnedEnds;
				                        supersetSelectors: #( #ownedEnds );
				                        yourself ]
]

{ #category : 'accessing' }
OPUMLTestAssociation >> ownedAttributes [

	^ ownedAttributes ifNil: [
			  ownedAttributes := (OPUMLToManyLinks on: self opposite: #owningClass:)
				                     slotSelector: #ownedAttributes;
				                     beComposite;
				                     beNamespaceMember;
				                     yourself ]
]

{ #category : 'accessing' }
OPUMLTestAssociation >> ownedEnds [

	^ ownedEnds ifNil: [
			  ownedEnds := (OPUMLToManyLinks on: self opposite: #owningAssociation:)
				               slotSelector: #ownedEnds;
				               beComposite;
				               beNamespaceMember;
				               supersetSelectors: #( #memberEnds );
				               yourself ]
]

{ #category : 'accessing' }
OPUMLTestAssociation >> ownedEnds: aCollection [

	self ownedEnds replaceAllWith: aCollection
]

{ #category : 'composite ownership' }
OPUMLTestAssociation >> subsetSelectorsFor: aSlotSelector [

	aSlotSelector = #memberEnds ifTrue: [ ^ #( #ownedEnds ) ].
	aSlotSelector = #ownedEnds ifTrue: [ ^ #( #navigableOwnedEnds ) ].
	^ super subsetSelectorsFor: aSlotSelector
]
