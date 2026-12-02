"
Test double subclassing OPUMLTestAssociation to model UML Extension single-valued ownedEnd redefinition and polymorphic subsetSelectorsFor: dispatch.
"
Class {
	#name : 'OPUMLTestExtension',
	#superclass : 'OPUMLTestAssociation',
	#instVars : [
		'ownedEnd'
	],
	#category : 'OpenPonk-UML-Meta-Tests-Models',
	#package : 'OpenPonk-UML-Meta-Tests',
	#tag : 'Models'
}

{ #category : 'accessing' }
OPUMLTestExtension >> ownedEnd [

	^ ownedEnd
]

{ #category : 'accessing' }
OPUMLTestExtension >> ownedEnd: aProperty [

	| oldEnd |
	oldEnd := ownedEnd.
	ownedEnd := aProperty.
	(OPUMLToOneLink on: self slot: #ownedEnd:)
		beComposite;
		beNamespaceMember;
		supersetSelectors: #( #memberEnds );
		updateFrom: oldEnd to: aProperty
]

{ #category : 'composite ownership' }
OPUMLTestExtension >> subsetSelectorsFor: aSlotSelector [

	aSlotSelector = #memberEnds ifTrue: [ ^ #( #ownedEnd: ) ].
	^ super subsetSelectorsFor: aSlotSelector
]
