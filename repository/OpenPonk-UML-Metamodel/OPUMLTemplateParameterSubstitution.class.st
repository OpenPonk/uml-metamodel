"
A TemplateParameterSubstitution relates the actual parameter to a formal TemplateParameter as part of a template binding.
"
Class {
	#name : 'OPUMLTemplateParameterSubstitution',
	#superclass : 'OPUMLElement',
	#instVars : [
		'formal',
		'ownedActual',
		'templateBinding',
		'actual'
	],
	#category : 'OpenPonk-UML-Metamodel-CommonStructure',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'CommonStructure'
}

{ #category : 'accessing' }
OPUMLTemplateParameterSubstitution >> actual [
	"The ParameterableElement that is the actual parameter for this TemplateParameterSubstitution."
	^ actual
]

{ #category : 'accessing' }
OPUMLTemplateParameterSubstitution >> actual: aParameterableElement [
	"The ParameterableElement that is the actual parameter for this TemplateParameterSubstitution."
	| anOldActual |
	anOldActual := actual.
	actual := aParameterableElement.
	(OPUMLToOneLink on: self identity slot: #actual:)
		updateFrom: anOldActual to: actual
]

{ #category : 'accessing' }
OPUMLTemplateParameterSubstitution >> formal [
	"The formal TemplateParameter that is associated with this TemplateParameterSubstitution."
	^ formal
]

{ #category : 'accessing' }
OPUMLTemplateParameterSubstitution >> formal: aTemplateParameter [
	"The formal TemplateParameter that is associated with this TemplateParameterSubstitution."
	formal := aTemplateParameter
]

{ #category : 'initialization' }
OPUMLTemplateParameterSubstitution >> initializeDirectGeneralizations [
	directGeneralizations := {
	}
]

{ #category : 'initialization' }
OPUMLTemplateParameterSubstitution >> initializeSharedGeneralizations [
	sharedGeneralizations at: #TemplateParameterSubstitution put: self.
]

{ #category : 'accessing' }
OPUMLTemplateParameterSubstitution >> ownedActual [
	"The ParameterableElement that is owned by this TemplateParameterSubstitution as its actual parameter."
	^ ownedActual
]

{ #category : 'accessing' }
OPUMLTemplateParameterSubstitution >> ownedActual: aParameterableElement [
	"The ParameterableElement that is owned by this TemplateParameterSubstitution as its actual parameter."
	| anOldOwnedActual |
	anOldOwnedActual := ownedActual.
	ownedActual := aParameterableElement.
	(OPUMLToOneLink on: self identity slot: #ownedActual:)
		beComposite;
		supersetSelectors: #( #actual: );
		updateFrom: anOldOwnedActual to: ownedActual
]

{ #category : 'accessing' }
OPUMLTemplateParameterSubstitution >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self ownedActual ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'subsetting' }
OPUMLTemplateParameterSubstitution >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #actual: ifTrue: [ ^ #( #ownedActual: ) ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLTemplateParameterSubstitution >> templateBinding [
	"The TemplateBinding that owns this TemplateParameterSubstitution."
	^ templateBinding
]

{ #category : 'accessing' }
OPUMLTemplateParameterSubstitution >> templateBinding: aTemplateBinding [
	"The TemplateBinding that owns this TemplateParameterSubstitution."
	| anOldTemplateBinding |
	anOldTemplateBinding := templateBinding.
	templateBinding := aTemplateBinding.
	(OPUMLToOneLink on: self identity slot: #templateBinding:)
		oppositeToMany: #parameterSubstitutions;
		updateFrom: anOldTemplateBinding to: templateBinding
]
