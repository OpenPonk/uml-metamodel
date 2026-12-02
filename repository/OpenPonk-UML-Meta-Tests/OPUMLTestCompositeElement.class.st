"
Base test double implementing the composite-ownership and polymorphic subset-query collaboration protocol used by UML link collections and single-valued links.
"
Class {
	#name : 'OPUMLTestCompositeElement',
	#superclass : 'Object',
	#instVars : [
		'compositeOwner',
		'compositeOwnerProperty',
		'compositeOwnerIsNamespaceMember'
	],
	#category : 'OpenPonk-UML-Meta-Tests-Models',
	#package : 'OpenPonk-UML-Meta-Tests',
	#tag : 'Models'
}

{ #category : 'composite ownership' }
OPUMLTestCompositeElement >> basicSetCompositeOwner: anOwner property: aSlotSelector isNamespaceMember: aBoolean [

	compositeOwner := anOwner.
	compositeOwnerProperty := aSlotSelector.
	compositeOwnerIsNamespaceMember := aBoolean
]

{ #category : 'composite ownership' }
OPUMLTestCompositeElement >> compositeOwner [

	^ compositeOwner
]

{ #category : 'composite ownership' }
OPUMLTestCompositeElement >> compositeOwnerIsNamespaceMember [

	^ compositeOwnerIsNamespaceMember
]

{ #category : 'composite ownership' }
OPUMLTestCompositeElement >> compositeOwnerProperty [

	^ compositeOwnerProperty
]

{ #category : 'initialization' }
OPUMLTestCompositeElement >> initialize [

	super initialize.
	compositeOwnerIsNamespaceMember := false
]

{ #category : 'copying' }
OPUMLTestCompositeElement >> postCopy [

	super postCopy.
	compositeOwner := nil.
	compositeOwnerProperty := nil.
	compositeOwnerIsNamespaceMember := false
]

{ #category : 'composite ownership' }
OPUMLTestCompositeElement >> subsetSelectorsFor: aSlotSelector [

	^ #(  )
]
